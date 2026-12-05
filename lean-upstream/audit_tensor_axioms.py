"""Check the declarations printed by the pinned Lean TensorLaw module."""

from pathlib import Path
import re
import sys

STANDARD = {"propext", "Classical.choice", "Quot.sound"}
EXPECTED = re.compile(r"^#print axioms (LeanUpstream\.TensorLaw\.\w+)$", re.MULTILINE)
REPORT = re.compile(
    r"'(LeanUpstream\.TensorLaw\.\w+)' "
    r"(?:depends on axioms:\s*\[([^\]]*)\]|does not depend on any axioms)"
)


def main():
    source = Path(sys.argv[1]).read_text()
    log = Path(sys.argv[2]).read_text()
    expected = EXPECTED.findall(source)
    reports = REPORT.findall(log)
    if not expected or sorted(expected) != sorted(name for name, _ in reports):
        raise SystemExit(f"TensorLaw axiom-report mismatch: expected {expected}, saw {reports}")
    for name, contents in reports:
        axioms = {axiom.strip() for axiom in contents.split(",") if axiom.strip()}
        if axioms - STANDARD:
            raise SystemExit(f"{name}: unexpected axioms {sorted(axioms - STANDARD)}")
        print(f"{name}: {', '.join(sorted(axioms)) or 'axiom-free'}")
    print(f"Verified {len(reports)} TensorLaw axiom reports")


if __name__ == "__main__":
    main()
