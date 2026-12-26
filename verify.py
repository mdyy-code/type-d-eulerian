"""Rebuild the Lean declarations and run the independent numerical checks."""
import argparse
from pathlib import Path
import re
import subprocess
import sys

root = Path(__file__).resolve().parent
allowed = {"propext", "Classical.choice", "Quot.sound"}
namespace = "TypeD"
entry = "Certificate.lean"
expected = {f"n{i}" for i in range(4, 20)}


def run(*args, capture=False):
    print("+", *args, flush=True)
    result = subprocess.run(args, cwd=root, text=True, encoding="utf-8", errors="replace",
                            stdout=subprocess.PIPE if capture else None,
                            stderr=subprocess.STDOUT)
    if result.returncode:
        if capture:
            print(result.stdout, file=sys.stderr)
        raise SystemExit(result.returncode)
    return result.stdout


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--fetch", action="store_true", help="get cached Mathlib imports")
    if parser.parse_args().fetch:
        imports = {m for p in root.glob("*.lean")
                   for m in re.findall(r"^(?:public )?import (Mathlib\.\S+)$",
                                       p.read_text("utf-8"), re.M)}
        if imports:
            run("lake", "exe", "cache", "get", *sorted(imports))
    run("lake", "build")
    log = run("lake", "env", "lean", "-DwarningAsError=true", entry, capture=True)
    print(log)
    reports = dict(re.findall(r"'" + namespace + r"\.(\w+)' depends on axioms:\s*\[([^\]]*)\]", log))
    if set(reports) != expected:
        raise SystemExit(f"Missing or unexpected axiom reports: {expected ^ set(reports)}")
    for name, raw in reports.items():
        extra = {ax.strip() for ax in raw.split(",")} - allowed
        if extra:
            raise SystemExit(f"Unexpected axioms of {name}: {extra}")
    print("PASS. All listed Lean results use only standard axioms.", flush=True)
    run(sys.executable, "check.py")


if __name__ == "__main__":
    main()
