#!/usr/bin/env python3
"""Figure 15: (a) the global zero circle, normalised alpha/b^(1/2) = e^{i gamma log b} with b = e,
for the first 40 zeros, with a hypothetical off-line pair for comparison;
(b) local Frobenius circles of the CM curve y^2 + xy = x^3 - x^2 - 2x - 1 (CM by Q(sqrt(-7))),
normalised eigenvalues pi_p/sqrt(p): split primes at free angles, inert primes at +-90 degrees."""
import os, math
import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
import mpmath as mp
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
def ap(p):
    # count affine points of y^2 + x y = x^3 - x^2 - 2x - 1 over F_p, plus infinity
    n = 1
    for x in range(p):
        for y in range(p):
            if (y*y + x*y - (x**3 - x*x - 2*x - 1)) % p == 0: n += 1
    return p + 1 - n
primes = [p for p in range(3, 80) if all(p % d for d in range(2, int(p**.5)+1)) and p != 7]
data = []
for p in primes:
    a = ap(p); inert = (p % 7) in (3, 5, 6)
    data.append((p, a, inert))
    if inert: assert a == 0, (p, a)
gam = [float(mp.zetazero(k).imag) for k in range(1, 41)]
plt.rcParams.update({'font.size': 9})
fig, (a1, a2) = plt.subplots(1, 2, figsize=(9.2, 4.3))
t = [2*math.pi*i/400 for i in range(401)]
for ax in (a1, a2):
    ax.plot([math.cos(s) for s in t], [math.sin(s) for s in t], color='#888888', lw=0.8)
    ax.set_aspect('equal'); ax.set_xlim(-1.6, 1.6); ax.set_ylim(-1.6, 1.6); ax.axis('off')
    ax.axhline(0, color='#dddddd', lw=0.5, zorder=0); ax.axvline(0, color='#dddddd', lw=0.5, zorder=0)
a1.scatter([math.cos(g) for g in gam], [math.sin(g) for g in gam], s=14, color='#1f4e79', zorder=3, label=r'zeros $\rho_1,\ldots,\rho_{40}$ (on the circle)')
d, g0 = 0.25, 2.0
a1.scatter([math.exp(d)*math.cos(g0), math.exp(-d)*math.cos(g0)], [math.exp(d)*math.sin(g0), math.exp(-d)*math.sin(g0)],
           s=26, facecolors='none', edgecolors='#c0392b', zorder=3, label=r'hypothetical pair $\delta=\pm0.25$')
a1.set_title('(a) global zero circle: radius fixed $\\Leftrightarrow$ RH,\nangle $\\gamma\\log b$ free', fontsize=9)
a1.legend(frameon=False, fontsize=7.5, loc='lower center', bbox_to_anchor=(0.5, -0.12))
for p, a, inert in data:
    if inert:
        a2.scatter([0, 0], [1, -1], s=30, color='#c0392b', zorder=3)
    else:
        th = math.acos(max(-1, min(1, a/(2*math.sqrt(p)))))
        a2.scatter([math.cos(th), math.cos(th)], [math.sin(th), -math.sin(th)], s=12, color='#1f4e79', zorder=3)
        if p < 30: a2.annotate(str(p), (1.13*math.cos(th), 1.13*math.sin(th)), fontsize=6.5, ha='center', va='center', color='#1f4e79')
a2.text(0.12, 1.18, 'inert $p$: $U_p^2=-I$', fontsize=7.5, color='#c0392b')
a2.scatter([], [], s=12, color='#1f4e79', label='split $p$: Hecke angle free')
a2.scatter([], [], s=30, color='#c0392b', label=r'inert $p$: angle frozen at $\pm\pi/2$')
a2.set_title('(b) local Frobenius circles $\\pi_p\\bar\\pi_p=p$, normalised:\nradius known, angle free or frozen', fontsize=9)
a2.legend(frameon=False, fontsize=7.5, loc='lower center', bbox_to_anchor=(0.5, -0.12))
fig.tight_layout(); fig.savefig(os.path.join(ROOT, 'paper', 'figures', 'fig15_two_circles.pdf'), bbox_inches='tight')
fig.savefig('/tmp/claude-0/-home-claude/cf93799a-fb7f-57c7-892c-558ec1b644f9/scratchpad/fig15.png', dpi=110, bbox_inches='tight')
print([(p,a) for p,a,i in data][:12])
