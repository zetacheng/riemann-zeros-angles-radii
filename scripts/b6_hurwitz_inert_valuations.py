# Exploration b6 (Claude, 30 Nov 2026): valuations of Hurwitz numbers of Z[i] at inert and split primes,
# compared with the odd-layer count sum_{e odd} floor(n/p^e). Run: python3 scripts/b6_hurwitz_inert_valuations.py
# Hurwitz numbers for Z[i]: wp(z)=z^-2+sum_{n>=4, 4|n} (2^n H_n/n) z^{n-2}/(n-2)!, with g2=4, g3=0
from fractions import Fraction as F
from sympy import multiplicity, factorial
N=600
c={1:F(4,20),2:F(0)}
for k in range(3,N//2+2):
    c[k]=F(3,(2*k+3)*(k-2))*sum(c[m]*c[k-1-m] for m in range(1,k-1))
H={}
for n in range(4,N+1,4):
    k=(n-2)//2  # z^{2k}=z^{n-2}
    H[n]=c[k]*factorial(n-2)*n/F(2)**n
def v(p,x):
    x=F(x); return (multiplicity(p,x.numerator) if x.numerator else 99)-multiplicity(p,x.denominator)
def odd(p,n):
    s=0;e=1
    while p**e<=n: s+=n//p**e; e+=2
    return s
print("H4,H8,H12 =",H[4],H[8],H[12])
for p in [3,7,11,19]:
    rows=[]
    for n in range(4,N+1,4):
        rows.append((n,v(p,H[n]),v(p,factorial(n)),odd(p,n)))
    print("p=%d  n: v(H_n) | v(n!) | sum_odd floor(n/p^e)"%p)
    print("  ",[r for r in rows if r[0] in (4,8,12,16,20,24,28,36,48,60,72,100,120,148,164,200)])
from collections import Counter
for p in [3,7,11,19,23,31,43]:
    d=Counter(v(p,H[n])-odd(p,n) for n in range(4,N+1,4))
    low=[n for n in range(4,N+1,4) if v(p,H[n])-odd(p,n)<0][:12]
    print(p, dict(sorted(d.items())), "neg at", low)
# split primes for contrast
for p in [5,13,17]:
    d=Counter(v(p,H[n])-odd(p,n) for n in range(4,N+1,4)); print("split",p,dict(sorted(d.items())))
