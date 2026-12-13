"""Instrument true division and powers for a dynamic exact-arithmetic audit."""
import ast
import contextlib
from fractions import Fraction
import io
import operator
from pathlib import Path

def exact(op,x,y):
    if not (type(x) in (int,Fraction) and type(y) in (int,Fraction)):
        raise TypeError("inexact operand")
    a = (operator.truediv if op=="div" else operator.pow)(x,y)
    if type(a) not in (int,Fraction):
        raise TypeError("inexact result")
    return a

class Audit(ast.NodeTransformer):
    def visit_BinOp(self,node):
        self.generic_visit(node)
        if isinstance(node.op,(ast.Div,ast.Pow)):
            name = "div" if isinstance(node.op,ast.Div) else "pow"
            return ast.copy_location(ast.Call(ast.Name("exact",ast.Load()),
                    [ast.Constant(name),node.left,node.right],[]),node)
        return node

    def visit_AugAssign(self,node):
        if isinstance(node.op,(ast.Div,ast.Pow)):
            if not isinstance(node.target,ast.Name):
                raise ValueError("unsupported target")
            op = ast.BinOp(ast.Name(node.target.id,ast.Load()),node.op,node.value)
            return ast.copy_location(ast.Assign([node.target],self.visit(op)),node)
        return self.generic_visit(node)

for name in ("verify.py","crosscheck.py"):
    f = Path(__file__).with_name(name)
    tree = ast.parse(f.read_text())
    for item in ast.walk(tree):
        if isinstance(item,ast.Assert) or (isinstance(item,ast.Constant) and type(item.value) in (float,complex)):
            raise ValueError("nonexact literal or removable check")
    code = compile(ast.fix_missing_locations(Audit().visit(tree)),name,"exec",optimize=1)
    with contextlib.redirect_stdout(io.StringIO()) as output:
        exec(code,{"__file__":str(f),"__name__":"__main__","exact":exact})
    if output.getvalue()!=f.with_suffix(".py.txt").read_text():
        raise RuntimeError("instrumented output changed")
    print(name,"all executed true divisions and powers exact, receipts matched")
