import Lean

open Lean

private def declarationKind : ConstantInfo → String
  | .axiomInfo _ => "axiom"
  | .defnInfo _ => "definition"
  | .thmInfo _ => "theorem"
  | .opaqueInfo _ => "opaque"
  | .quotInfo _ => "quotient"
  | .inductInfo _ => "inductive"
  | .ctorInfo _ => "constructor"
  | .recInfo _ => "recursor"

private def recursorRefs (info : ConstantInfo) : Array Name :=
  match info with
  | .inductInfo v => v.ctors.toArray
  | .ctorInfo v => #[v.induct]
  | .recInfo v =>
      v.rules.foldl (fun refs rule => refs ++ #[rule.ctor] ++ rule.rhs.getUsedConstants)
        v.all.toArray
  | _ => #[]

private def namesJson (refs : Array Name) : Json :=
  toJson (refs.map Name.toString)

def main (args : List String) : IO UInt32 := do
  let output :: roots := args
    | throw (IO.userError "usage: lean --run extract_upstream_dependencies.lean output.jsonl [roots ...]")
  let roots := if roots.isEmpty then
    ["New.star_inequality", "New.grh", "riemannHypothesis", "LFunction_eq_zero_re"] else roots
  let roots := roots.map String.toName
  initSearchPath (← findSysroot)
  let env ← importModules #[{ module := "Main".toName }] {} (level := .private)
  let handle ← IO.FS.Handle.mk output .write
  handle.putStrLn ((Json.mkObj [
    ("lean", toJson Lean.versionString), ("roots", toJson (roots.map Name.toString)),
    ("module", toJson "Main"), ("importLevel", toJson "private")]).compress)
  let mut queue := roots.toArray
  let mut seen : NameHashSet := {}
  for root in roots do
    seen := seen.insert root
  let mut cursor := 0
  while cursor < queue.size do
    let name := queue[cursor]!
    cursor := cursor + 1
    let some info := env.find? name
      | throw (IO.userError s!"unresolved referenced constant: {name}")
    let typeRefs := info.type.getUsedConstants
    let bodyRefs := (info.value? (allowOpaque := true)).map Expr.getUsedConstants |>.getD #[]
    let structureRefs := recursorRefs info
    let (proofRefs, definitionRefs) := match info with
      | .thmInfo _ => (bodyRefs, #[])
      | _ => (#[], bodyRefs)
    let moduleName := (env.getModuleIdxFor? name).map
      (fun index => env.header.moduleNames[index.toNat]!.toString)
    handle.putStrLn ((toJson #[
      toJson name.toString, toJson moduleName, toJson (declarationKind info),
      namesJson typeRefs, namesJson proofRefs, namesJson definitionRefs,
      namesJson structureRefs]).compress)
    for refs in #[typeRefs, proofRefs, definitionRefs, structureRefs] do
      for dep in refs do
        if !seen.contains dep then
          seen := seen.insert dep
          queue := queue.push dep
  handle.flush
  IO.println s!"Extracted {queue.size} declarations from {Lean.versionString}."
  return 0
