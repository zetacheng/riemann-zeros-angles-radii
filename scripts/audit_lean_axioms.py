"""Compare the repository's #print axioms directives with a full Lake build log."""
import argparse
from collections import Counter
from pathlib import Path
import re


CI_LOG_PREFIX = re.compile(
    r"(?m)^(?:[^\t\n]*\t){0,2}\d{4}-\d\d-\d\dT\d\d:\d\d:\d\d(?:\.\d+)?Z[ \t]?"
)
STANDARD_AXIOMS = {"propext", "Classical.choice", "Quot.sound"}
LEAN_DIRECTORY = Path(__file__).resolve().parents[1] / "lean"
BUILD_INFO = re.compile(r"(?m)^info: .*?([^/\s]+\.lean):(\d+):\d+: (.*)$")
DIRECTIVE = re.compile(r"^\s*#print axioms ([\w.'₀-₉]+)\s*$")
REPORT = re.compile(
    r"^'(.+)' (?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)$"
)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("build_log", type=Path)
    args = parser.parse_args()
    expected = Counter()
    for path in LEAN_DIRECTORY.glob("*.lean"):
        for line_number, line in enumerate(path.read_text().splitlines(), 1):
            if re.match(r"^\s*(?:axiom|sorry|admit)\b", line):
                raise SystemExit(f"Unexpected declaration in {path.name}:{line_number}")
            directive = DIRECTIVE.fullmatch(line)
            if directive:
                expected[path.name, line_number, directive[1].rsplit(".", 1)[-1]] += 1
            elif line.lstrip().startswith("#print axioms "):
                raise SystemExit(f"Unrecognized directive in {path.name}:{line_number}")
    log = re.sub(r"\x1b\[[0-?]*[ -/]*[@-~]", "", args.build_log.read_text())
    # GitHub CLI logs prefix each output line with a job, a step and an ISO timestamp.
    log = CI_LOG_PREFIX.sub("", log)
    if re.search(r"uses 'sorry'|\bsorryAx\b", log):
        raise SystemExit("Found sorry in the build log")
    if "Build completed successfully." not in log:
        raise SystemExit("Missing successful Lake build result")
    observed = Counter()
    for file_name, line_number, message in BUILD_INFO.findall(re.sub(r",\n[ \t]+", ", ", log)):
        report = REPORT.fullmatch(message)
        if report:
            name, axioms = report.groups()
            reported = set(axioms.split(", ")) if axioms else set()
            if reported - STANDARD_AXIOMS:
                raise SystemExit(f"{name} uses unexpected axioms: {reported - STANDARD_AXIOMS}")
            observed[file_name, int(line_number), name.rsplit(".", 1)[-1]] += 1
    if observed != expected:
        raise SystemExit(
            f"Missing audit reports: {expected - observed}\nExtra reports: {observed - expected}"
        )
    print(f"{sum(observed.values())} axiom reports passed (standard axioms only)")


if __name__ == "__main__":
    main()
