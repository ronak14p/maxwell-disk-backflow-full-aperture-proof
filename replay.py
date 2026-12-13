"""Replay in isolated stdlib-only processes and compare stdout to the receipts."""
import ast
import subprocess
import sys
from pathlib import Path
root = Path(__file__).resolve().parent
for file in ('verify.py','crosscheck.py'):
    path = root/file
    for t in ast.walk(ast.parse(path.read_text(encoding="utf-8"))):
        if isinstance(t,ast.Assert) or (isinstance(t,ast.Constant) and type(t.value) in (float,complex)):
            raise ValueError(file+" contains a disabled check or a non-exact literal")
    proc = subprocess.run([sys.executable,"-I","-S","-O","-B",str(path)],
                          capture_output=True,check=True)
    if (proc.stderr or proc.stdout != (root/(file+".txt")).read_bytes()
            or proc.stdout.count(b"REJECT ") != 8):
        raise RuntimeError(file+" output mismatch")
    print(file,"isolated replay matched, eight negative controls rejected")
