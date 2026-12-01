#!/usr/bin/env python3
"""Create Round 111 artifacts from the pinned Lean ConstantInfo JSONL export."""

import argparse
from collections import Counter, deque
import json
from pathlib import Path


UPSTREAM = "5b395ffb49b628e2f373f664a8160f4fbfb7e88c"
TAUCETI = "2a9233e5be32675476ae438bef6f6dd4ba93eb64"
EDGE_KINDS = ("type", "proof", "definition", "kernel")
ANCHORS = {
    "P": (
        "New.Data.primeSum", "New.Data.totalRemainder", "ArithmeticFunction.vonMangoldt",
        "New.lambdaKResidueClass", "New.primeRemainder", "DirichletCharacter.LFunction",
        "New.integral_primeRemainder", "New.IsPolar.landau",
    ),
    "V": (
        "New.Data.directionAmount", "New.Data.mainAmount", "New.TwistedLattice.CovolumeLe",
        "New.TwistedLattice.IndexLe", "Matrix.det", "TauCeti.PrimePadicIso.HeightLe",
        "New.TwistedLattice.covolume_add_index_nonneg",
        "TauCeti.PrimePadicIso.HeightLe.nonneg_of_one",
    ),
    "S": (
        "New.exists_isRegularFamily", "New.Data.IsRegularFamily", "New.Data.HasDenominatorsLe",
        "New.Data.enough_forms", "New.Data.exists_span_isAuxiliaryForm_eq_top",
        "New.Data.injective_lift_targetLattice",
    ),
}
# Arrow direction is dependent -> dependency. This is a reviewed mathematical subgraph,
# with each edge checked for a supporting path but not asserted to be a direct Lean edge.
SEMANTIC = {
    "New.grh": ("New.eventually_primeRemainder_le_mul_rpow", "New.LFunction_ne_zero_of_primeRemainder_le"),
    "New.LFunction_ne_zero_of_primeRemainder_le": ("New.sum_entireL_orders_eq_twisted_of_primeRemainder_le",),
    "New.sum_entireL_orders_eq_twisted_of_primeRemainder_le": (
        "New.isPolar_primeRemainder", "New.IsPolar.landau"),
    "New.isPolar_primeRemainder": ("New.integral_primeRemainder",),
    "New.eventually_primeRemainder_le_mul_rpow": ("New.eventually_primeRemainder_natCast_le",),
    "New.eventually_primeRemainder_natCast_le": (
        "New.Data.primeRemainder_le", "New.eventually_exists_data_scales",
        "New.eventually_abs_primeRemainder_exp_le"),
    "New.Data.primeRemainder_le": ("New.star_inequality", "New.Data.totalRemainder_eq"),
    "New.star_inequality": (
        "New.Data.enough_forms", "New.Data.integral_forms_long",
        "New.Data.span_short_integralRamified_eq_top", "New.Data.indexLe_normalizedPoincare"),
    "New.Data.span_short_integralRamified_eq_top": ("New.Data.mainAmount_sub_add_two_mul_sum_gain",),
    "New.Data.mainAmount_sub_add_two_mul_sum_gain": (
        "New.Data.two_mul_sum_gain_mul_log", "New.Data.totalRemainder", "New.Data.directionAmount"),
    "New.Data.totalRemainder_eq": ("New.Data.sum_aPlaces_primeSum",),
    "New.Data.sum_aPlaces_primeSum": ("New.Data.sum_aPlaces_lambdaKResidueClass_mul_posPart",),
    "New.Data.integral_forms_long": ("New.Data.integral_forms_long_with_completion_cost",),
    "New.Data.integral_forms_long_with_completion_cost": (
        "New.Data.exists_hasSmallRatios_heightLe_liftDeterminant_div",
        "New.Data.exists_span_isAuxiliaryForm_eq_top", "New.TwistedLattice.covolume_add_index_nonneg"),
    "New.Data.exists_hasSmallRatios_heightLe_liftDeterminant_div": (
        "New.exists_isRegularFamily", "New.Data.heightLe_liftDeterminant_ratio"),
    "New.Data.heightLe_liftDeterminant_ratio": ("New.Data.heightLe_inv_heckeValueProd_div",),
    "New.TwistedLattice.covolume_add_index_nonneg": (
        "New.TwistedLattice.heightLe_volume_div", "TauCeti.PrimePadicIso.HeightLe.nonneg_of_one"),
}
UPSTREAM_ROOTS = ("New.star_inequality", "New.grh", "riemannHypothesis", "LFunction_eq_zero_re")
CANDIDATES = (
    "New.Data.mainAmount_sub_add_two_mul_sum_gain", "New.Data.span_short_integralRamified_eq_top",
    "New.Data.integral_forms_long_with_completion_cost", "New.Data.integral_forms_long",
    "New.star_inequality", "New.Data.primeRemainder_le", "New.grh",
)


def save(path, obj):
    path.write_text(json.dumps(obj, sort_keys=True, separators=(",", ":")) + "\n")


def read_graph(path):
    with path.open() as handle:
        metadata = json.loads(next(handle))
        rows = [json.loads(line) for line in handle]
    names = {row[0]: i for i, row in enumerate(sorted(rows))}
    if len(names) != len(rows):
        raise ValueError("duplicate printable declaration name")
    rows.sort()
    modules = sorted({row[1] for row in rows if row[1] is not None})
    module_ids = {module: i for i, module in enumerate(modules)}
    nodes = [
        [name, module_ids.get(module), kind,
         *[sorted({names[ref] for ref in refs}) for refs in fields]]
        for name, module, kind, *fields in rows
    ]
    return metadata, nodes, modules, names


def reach(start, adjacency, blocked=()):
    next_hop = dict.fromkeys(start)
    queue = deque(start)
    blocked = set(blocked)
    while queue:
        current = queue.popleft()
        for following in adjacency[current]:
            if following not in next_hop and following not in blocked:
                next_hop[following] = current
                queue.append(following)
    return next_hop


def classify(nodes, names, graph, reverse):
    group_paths = {
        group: reach([names[name] for name in anchors], reverse)
        for group, anchors in ANCHORS.items()
    }
    masks = ["".join(group for group, paths in group_paths.items() if i in paths)
             for i in range(len(nodes))]
    first_contacts = [nodes[i][0] for i, group in enumerate(masks)
                      if len(group) > 1 and all(masks[j] != group for j in graph[i])]
    return {
        "legend": "Node IDs match raw-dependencies.json; nextHop[group][node] is one shortest edge towards any anchor; -1 means absent, -2 means anchor.",
        "anchors": ANCHORS,
        "maskByNode": masks,
        "counts": Counter(masks),
        "nextHop": {group: [-1 if i not in paths else (-2 if paths[i] is None else paths[i])
                            for i in range(len(nodes))]
                    for group, paths in group_paths.items()},
        "rawFirstContacts": first_contacts,
    }


def path_between(source, target, graph, names, nodes, blocked=()):
    s, t = names[source], names[target]
    paths = reach([s], graph, [names[b] for b in blocked])
    if t not in paths:
        return []
    trail = [t]
    while trail[-1] != s:
        trail.append(paths[trail[-1]])
    return [nodes[i][0] for i in reversed(trail)]


def delta_ids(ids):
    previous = 0
    deltas = []
    for index in ids:
        deltas.append(index - previous)
        previous = index
    return deltas


def read_previous_raw(path):
    data = json.loads(path.read_text())
    if data.get("upstream") != UPSTREAM or data.get("tauCeti") != TAUCETI:
        raise ValueError("wrong pinned artifact")
    if "edgeIdEncoding" in data:
        raise ValueError("expected the absolute-ID extraction artifact")
    metadata = {key: data[key] for key in ("lean", "roots", "module", "importLevel")}
    nodes = data["nodes"]
    return metadata, nodes, data["modules"], {row[0]: i for i, row in enumerate(nodes)}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("jsonl", type=Path)
    parser.add_argument("out", type=Path)
    parser.add_argument("--from-raw", action="store_true",
                        help="repack an earlier pinned raw graph written with absolute IDs")
    args = parser.parse_args()
    metadata, nodes, modules, names = (
        read_previous_raw(args.jsonl) if args.from_raw else read_graph(args.jsonl)
    )
    if metadata["lean"] != "4.37.0-rc1" or tuple(metadata["roots"]) != UPSTREAM_ROOTS:
        raise ValueError(f"unexpected extraction metadata: {metadata}")
    for root in UPSTREAM_ROOTS:
        if nodes[names[root]][2] != "theorem" or not nodes[names[root]][4]:
            raise ValueError(f"no proof expression for {root}")
    graph = [sorted(set().union(*row[3:])) for row in nodes]
    reverse = [[] for _ in nodes]
    for i, deps in enumerate(graph):
        for j in deps:
            reverse[j].append(i)
    counts = {
        kind: sum(len(row[3 + index]) for row in nodes)
        for index, kind in enumerate(EDGE_KINDS)
    }
    raw = {"upstream": UPSTREAM, "tauCeti": TAUCETI, **metadata,
           "nodeFields": ["name", "moduleId", "kind", *EDGE_KINDS],
           "modules": modules, "nodes": nodes, "typedEdgeCounts": counts,
           "uniqueDirectedEdges": sum(map(len, graph))}
    args.out.mkdir(parents=True, exist_ok=True)
    # Delta coding keeps the typed, lossless JSON graph under GitHub's file limit.
    raw["edgeIdEncoding"] = "cumulative sum from zero, independently for each typed adjacency list"
    raw["nodes"] = [[*row[:3], *(delta_ids(ids) for ids in row[3:])] for row in nodes]
    save(args.out / "raw-dependencies.json", raw)
    del raw["nodes"]
    classified = classify(nodes, names, graph, reverse)
    classified["rootReachability"] = {name: len(reach([names[name]], graph)) for name in UPSTREAM_ROOTS}
    save(args.out / "classified-dependencies.json", classified)

    def path(source, target, blocked=()):
        return path_between(source, target, graph, names, nodes, blocked)

    semantic_edges = {source: {dep: path(source, dep) for dep in deps}
                      for source, deps in SEMANTIC.items()}
    if any(not p for paths in semantic_edges.values() for p in paths.values()):
        raise ValueError("a reviewed semantic edge has no formal support")
    cut_queries = {
        "arithmeticRootToRemainderWithoutShortForms":
            ("New.star_inequality", "New.Data.totalRemainder", ["New.Data.span_short_integralRamified_eq_top"]),
        "arithmeticRootToDefectWithoutRankGeneration":
            ("New.star_inequality", "New.Data.directionAmount", ["New.Data.enough_forms"]),
        "arithmeticRootToSelectorWithoutVolumeBound":
            ("New.star_inequality", "New.exists_isRegularFamily", ["New.Data.integral_forms_long"]),
        "analyticRootToRemainderWithoutArithmeticBound":
            ("New.grh", "New.primeRemainder", ["New.star_inequality"]),
    }
    save(args.out / "interface-candidates.json", {
        "semanticEdgesWithSupportingPaths": semantic_edges,
        "candidateMasks": {name: classified["maskByNode"][names[name]] for name in CANDIDATES},
        "cutQueries": {label: {"source": source, "target": target, "cuts": cuts, "remainingPath": path(source, target, cuts)}
                       for label, (source, target, cuts) in cut_queries.items()},
    })
    lines = ["digraph Round111 {", "  rankdir=LR;", "  node [shape=box];"]
    lines.extend(f'  "{source}" -> "{target}";' for source, targets in SEMANTIC.items() for target in targets)
    (args.out / "theorem-dependencies.dot").write_text("\n".join([*lines, "}", ""]))
    print(f"{len(nodes)} declarations; {raw['uniqueDirectedEdges']} directed pairs; typed edges {counts}")
    print(f"classification counts: {dict(sorted(classified['counts'].items()))}")


if __name__ == "__main__":
    main()
