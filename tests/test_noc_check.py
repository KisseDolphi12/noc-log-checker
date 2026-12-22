import json
import subprocess
import sys
from pathlib import Path
import unittest

ROOT = Path(__file__).resolve().parent.parent
CLI = ROOT / "noc_check"


class TestNocCheck(unittest.TestCase):
    def test_missing_log_returns_exit_2_and_valid_json(self):
        proc = subprocess.run(
            [sys.executable, str(CLI), "--log", "does_not_exist.log", "--json"],
            cwd=ROOT,
            capture_output=True,
            text=True,
        )
        self.assertEqual(proc.returncode, 2)
        data = json.loads(proc.stdout)
        self.assertEqual(data["overall_status"], "missing")
        self.assertEqual(data["exit_code"], 2)


if __name__ == "__main__":
    unittest.main()
