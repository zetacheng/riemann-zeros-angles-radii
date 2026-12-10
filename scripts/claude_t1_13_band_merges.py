"""T1.13: merge two prime-digit bands q = |nu_G| at a time (valid partition bounds) to locate the cross-band part of the gap."""
import sys; import os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from claude_t1_12_prime_digit_filtration import setup, mat
from claude_t1_composite_inputs import elem_divisors
from claude_t1_13_dual_threshold import legendre
for args in ((3,2,2,1),(3,3,2,1),(3,4,2,1)):
    K,CB,rows,cols,vpref,vd=setup(*args); nv=args[2]*args[3]; r=len(rows)
    sK=sorted(elem_divisors(mat(K,rows,cols)))
    qs=sorted(set(sum(c[1][nv:]) for c in cols))
    def gspec(G): return [x-vpref for x in elem_divisors(mat(K,rows,G))] if G else []
    print(args, "actual", sum(sK))
    for i in range(len(qs)-1):
        for j in range(i+1,len(qs)):
            # merge bands qs[i] and qs[j], keep others separate
            terms=[]
            merged=[c for c in cols if sum(c[1][nv:]) in (qs[i],qs[j])]
            terms+=gspec(merged)
            for q in qs:
                if q not in (qs[i],qs[j]): terms+=gspec([c for c in cols if sum(c[1][nv:])==q])
            print(f"   merge bands {qs[i]},{qs[j]}: bound {r*vpref+legendre(r,terms)}")
