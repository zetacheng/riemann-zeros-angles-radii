"""Check the named axiom reports from a pinned Lean module."""

from pathlib import Path
import re
import sys

STANDARD = {"propext", "Classical.choice", "Quot.sound"}

def main():
    module_path = Path(sys.argv[1])
    module = module_path.stem
    namespace = re.escape(f"LeanUpstream.{module}")
    declaration = rf"{namespace}\.\w+"
    expected = re.findall(rf"^#print axioms ({declaration})$", module_path.read_text(), re.MULTILINE)
    reports = re.findall(
        rf"'({declaration})' (?:depends on axioms:\s*\[([^\]]*)\]|does not depend on any axioms)",
        Path(sys.argv[2]).read_text(),
    )
    if not expected or sorted(expected) != sorted(name for name, _ in reports):
        raise SystemExit(f"{module} axiom-report mismatch: expected {expected}, saw {reports}")
    for name, contents in reports:
        axioms = {axiom.strip() for axiom in contents.split(",") if axiom.strip()}
        if axioms - STANDARD:
            raise SystemExit(f"{name}: unexpected axioms {sorted(axioms - STANDARD)}")
        print(f"{name}: {', '.join(sorted(axioms)) or 'axiom-free'}")
    print(f"Verified {len(reports)} {module} axiom reports")


if __name__ == "__main__":
    main()
