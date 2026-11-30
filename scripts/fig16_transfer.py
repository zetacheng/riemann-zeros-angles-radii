#!/usr/bin/env python3
"""Figure 16: the transfer route from local Frobenius rigidity to global radial rigidity in the
verified proof. Solid arrows: established in the proof. Dashed: open bridges (research questions)."""
import os
import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
from matplotlib.patches import FancyBboxPatch, FancyArrowPatch
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
plt.rcParams.update({'font.size': 8})
fig, ax = plt.subplots(figsize=(9.2, 4.6)); ax.set_xlim(0, 10); ax.set_ylim(0, 5.2); ax.axis('off')
B = {}
def box(key, x, y, text, col='#1f4e79', w=2.1, h=0.85, dashed=False):
    p = FancyBboxPatch((x-w/2, y-h/2), w, h, boxstyle='round,pad=0.04', fc='white', ec=col, lw=1.1, ls='--' if dashed else '-')
    ax.add_patch(p); ax.text(x, y, text, ha='center', va='center', fontsize=7.4, color='#222222'); B[key] = (x, y, w, h)
def arrow(a, b, dashed=False, col='#1f4e79', label=None, side='a', rad=0.0):
    xa, ya, wa, ha = B[a]; xb, yb, wb, hb = B[b]
    if abs(ya-yb) < 0.1: s, e = (xa+wa/2, ya), (xb-wb/2, yb)
    else: s, e = (xa, ya-ha/2 if yb < ya else ya+ha/2), (xb, yb+hb/2 if yb < ya else yb-hb/2)
    ar = FancyArrowPatch(s, e, arrowstyle='-|>', mutation_scale=9, color=col, lw=1.0, ls='--' if dashed else '-', connectionstyle=f'arc3,rad={rad}')
    ax.add_patch(ar)
    if label:
        mx, my = (s[0]+e[0])/2, (s[1]+e[1])/2
        ax.text(mx, my+0.6, label, ha='center', fontsize=6.6, color=col)
box('frob', 1.35, 4.3, 'local Frobenius\n$\\pi\\bar\\pi=p$; inert: $U_p^2=-I$')
box('fg', 4.0, 4.3, 'height-2 formal group\nodd Frobenius layers')
box('w', 6.65, 4.3, 'partner weights\n$1-\\chi_K(p^e)$, ramp $(x/n-1)_+$')
box('A', 6.65, 2.6, 'composite lift $\\times m$\nrepeated finite gain (Thm A)')
box('Bt', 4.0, 2.6, 'selected rank\n$\\geq(1-4/b^2)d_T$ (Thm B)')
box('C', 1.35, 2.6, 'independent volume\nL-values, Rallis (Thm C)')
box('glob', 4.0, 0.85, 'one-sided bound $\\Rightarrow$ no zero with $\\mathrm{Re}\\,\\rho>1/2$\n(global radius, angle not determined)', w=4.4)
box('open', 8.75, 2.6, 'simpler source of an\nindependent degree?', col='#c0392b', w=1.9, dashed=True)
arrow('frob', 'fg', label='same fact: $p$ inert')
arrow('fg', 'w', label='established')
arrow('w', 'A')
ax.annotate('', xy=(4.0+1.05, 2.6), xytext=(6.65-1.05, 2.6), arrowprops=dict(arrowstyle='-|>', color='#1f4e79', lw=1.0))
ax.annotate('', xy=(1.35+1.05, 2.6), xytext=(4.0-1.05, 2.6), arrowprops=dict(arrowstyle='-|>', color='#1f4e79', lw=1.0))
ax.annotate('', xy=(2.4, 0.85+0.43), xytext=(1.6, 2.6-0.43), arrowprops=dict(arrowstyle='-|>', color='#1f4e79', lw=1.0))
ax.annotate('', xy=(5.6, 0.85+0.43), xytext=(6.4, 2.6-0.43), arrowprops=dict(arrowstyle='-|>', color='#1f4e79', lw=1.0))
ax.plot([8.75, 8.75, 1.15], [2.6-0.43, 1.82, 1.82], color='#c0392b', lw=1.0, ls='--')
ax.annotate('', xy=(1.15, 2.6-0.43), xytext=(1.15, 1.82), arrowprops=dict(arrowstyle='-|>', color='#c0392b', lw=1.0, ls='--'))
ax.text(7.9, 1.9, 'replace Thm C?', fontsize=6.6, color='#c0392b', ha='center')
ax.annotate('', xy=(1.8-0.05, 0.85), xytext=(0.3, 4.3-0.43),
            arrowprops=dict(arrowstyle='-|>', color='#c0392b', lw=1.0, ls='--', connectionstyle='arc3,rad=0.25'))
ax.text(0.05, 1.3, 'direct spectral map\nlocal $\\to$ global circle?', fontsize=6.6, color='#c0392b')
ax.text(1.35, 3.55, 'quarter turn alone does not\ngive the divisibility', fontsize=6.4, color='#888888', ha='center')
ax.plot([], [], color='#1f4e79', lw=1.0, label='established in the verified proof')
ax.plot([], [], color='#c0392b', lw=1.0, ls='--', label='open question')
ax.legend(frameon=False, fontsize=7, loc='lower right', bbox_to_anchor=(1.0, 0.02))
fig.tight_layout(); fig.savefig(os.path.join(ROOT, 'paper', 'figures', 'fig16_transfer.pdf'), bbox_inches='tight')
fig.savefig('/tmp/claude-0/-home-claude/cf93799a-fb7f-57c7-892c-558ec1b644f9/scratchpad/fig16.png', dpi=110, bbox_inches='tight')
