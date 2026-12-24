import sys, importlib, gen
for m in sys.argv[2:]: importlib.import_module(m)
if len(sys.argv)>1 and sys.argv[1].startswith("-"): gen.QUIET=True; sys.argv[1]=sys.argv[1][1:]
gen.review(sys.argv[1] if sys.argv[1]!="." else None)
