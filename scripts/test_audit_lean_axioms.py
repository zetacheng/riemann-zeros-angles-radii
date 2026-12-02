"""Regression checks for local and timestamped GitHub CLI axiom logs."""
from contextlib import redirect_stdout
from io import StringIO
from pathlib import Path
from tempfile import TemporaryDirectory
import unittest
from unittest.mock import patch

import audit_lean_axioms


class AxiomLogTests(unittest.TestCase):
    def audit(self, lines, prefix="", expected_error=None):
        with TemporaryDirectory() as directory:
            root = Path(directory)
            (root / "Example.lean").write_text("#print axioms Example.test\n")
            log = root / "build.log"
            log.write_text("\n".join(prefix + line for line in lines))
            with (
                patch.object(audit_lean_axioms, "LEAN_DIRECTORY", root),
                patch("sys.argv", ["audit_lean_axioms.py", str(log)]),
                redirect_stdout(StringIO()) as out,
            ):
                if expected_error is None:
                    audit_lean_axioms.main()
                    self.assertIn("1 axiom reports passed", out.getvalue())
                else:
                    with self.assertRaisesRegex(SystemExit, expected_error):
                        audit_lean_axioms.main()

    def test_local_and_timestamped_wrapped_report(self):
        lines = [
            "info: ././Example.lean:1:0: 'Example.test' depends on axioms: [propext,",
            "  Quot.sound]",
            "Build completed successfully.",
        ]
        for prefix in (
            "",
            "2026-12-02T02:43:11Z ",
            "job name\tRun Lean\t2026-12-02T02:43:11.1172193Z ",
        ):
            with self.subTest(prefix=prefix):
                self.audit(lines, prefix)

    def test_timestamped_log_retains_validation(self):
        prefix = "build\tRun Lean\t2026-12-02T02:43:11.1172193Z "
        success = "Build completed successfully."
        self.audit([success], prefix, "Missing audit reports")
        self.audit([
            "info: ./Example.lean:1:0: 'Example.test' depends on axioms: [Example.extra]",
            success,
        ], prefix, "unexpected axioms")
        self.audit([
            "info: ./Example.lean:1:0: 'Example.test' depends on axioms: [sorryAx]",
            success,
        ], prefix, "Found sorry")


if __name__ == "__main__":
    unittest.main()
