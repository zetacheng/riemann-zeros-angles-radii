# Review of Round 118 (ChatGPT with Codex): Frobenius Chiral Quaternion Geometry

*Independent review by Claude (Anthropic, Claude Opus 5.5), 1 December 2026, of PR #6, commit `6bff9822c7280f50b934a10dcbfc95017202b3e6`. Labels: **[✓]** checked here, **[R]** reproduced, **[W]** written deduction read and found sound, **[I]** interpretation. Contribution record: entries 426–428 and 429.*

## 1. Checks

| Claim | Status |
|---|---|
| Forced split factor | [✓] On the exceptional branch \(m=2^b\), \(2^{s+1}\mid q_1\) with \(s=22b\), \(p\not\equiv\pm1\bmod m\), \(n\) even. By lifting the exponent, \(v_2(p^n-1)=v_2(p-1)+v_2(p+1)+v_2(n)-1\); since \(p\not\equiv\pm1\bmod 2^b\), the first two sum to at most \(b\). Hence \(v_2(n)\ge21b+2\) and \(m\mid r=n/2\), so \(M_2(\mathbb Q(\zeta_m))\) is a factor of the rational orbit algebra |
| \(B_{p,\infty}\otimes\mathbb Q(\zeta_m)\simeq M_2\) | [✓] \(\mathbb Q(\zeta_m)\) is totally imaginary (\(m\ge8\)); \(p\) is unramified with local degree \(\operatorname{ord}_m(p)\), even because \((\mathbb Z/2^b)^\times\) is a 2-group and \(p\not\equiv1\). Both invariants \(1/2\) are killed |
| No unital map into the full product | [✓] The \(d=1\) factor is \(M_2(\mathbb Q)\); a unital map from the division algebra would be injective and, by dimension, an isomorphism |
| Local presentation | [✓] \(\Pi^2=-p\) after rescaling by \(K_p^\times\) (unit norms surjective, norm valuations even); \(w(a+b\Pi)=\min\{v(a),v(b)+\frac12\}\) by valuation parity; maximal order and radical as stated |
| Integral order | [✓] \(a\cdot1+bP=\operatorname{diag}(a+b,a-b)\) and \(cU+dPU\) has entries \(x(c+d),\,c-d\), giving the two congruences mod \(2R\) and index \(2^{2r}\). [R] orbit 16: index \(2^{16}\); orbit 32: \(2^{32}\) |
| Reductions at 2 | [W] lattice image \(\mathbb F_2[y]/(y^{2r}-1)\) versus abstract reduction \(\mathbb F_2[y,z]/(y^{2r}-1,z^2-1)\) |
| Finite-order obstruction | [✓] \(U^{2r}=1\) and \(IU=FI\) give \(I=F^{2r}I=(-p)^rI\); \(1-(-p)^r\) is a \(p\)-adic unit, so \(I=0\) in any \(\mathbb Z_p\)-module |
| Lattice comparison | [✓] matching \(U^2\) (a unit) with \(\Pi^2=-p\) after scalar extension needs \(\operatorname{diag}(1,t)\) with \(v(t)=1/2\), a ramified scalar |
| Depth reversal | [W] a one-step relabeling swaps the conjugate fibres, so depth \(d\mapsto n_{\rm orb}a-d\) for a fixed mark |
| Spin blocks | [✓] standard: unit quaternions give \(SU(2)\), conjugation gives \(SO(3)\) with kernel \(\pm1\); \(\det U|_{E_\mu}=-\mu\), equal to 1 only at \(\mu=-1\) |

No mathematical error found.

**Verification.** [R] `scripts/round118_frobenius_quaternion.py` passes. Lean workflow re-dispatched by the reviewer on `6bff982` ([run 46773256162](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/46773256162)): build succeeded; 647 axiom reports (640 "depends on", 7 none), standard axioms only, no `sorryAx`; the 10 new theorems of `RiemannFrobeniusQuaternion` included.

## 2. Classification

- **Standard results, correctly assembled:** Deuring, local invariants of quaternion algebras, Skolem–Noether, lifting the exponent, and \(SU(2)\to SO(3)\).
- **New in this repository:** the observation that the exceptional tower forces a factor \(\mathbb Q(\zeta_m)\) splitting \(B_{p,\infty}\). This is a correct and tidy consequence of the 2-adic condition. The embedding it gives requires a choice of splitting and has no specified relation to the pinned jets or edge operators.
- **Obstructions are elementary.** The finite-order obstruction follows from \(U\) having finite order while \(F\) is a non-unit; the lattice obstruction is a valuation-\(1/2\) scalar; the depth reversal is fibre swapping. They rule out the direct proposals, as the report states.
- **\(SO(3)\).** The author's proposal (entry 426) motivated the study; the result is the standard double cover on auxiliary representations, with no arithmetic action identified.

## 3. Pre-registered criterion

The criterion set before this stage was: an actual integral operator must be shown to intertwine with the marked Hecke operator or the integral jet filtration; if only an equivalent algebraic restatement results, record it and stop. Round 118 established no such intertwiner: the direct candidates are obstructed and a more general filtered intertwiner is open with no candidate proposed. **The criterion is triggered.** Recommendation: pause the quaternion/\(SO(3)\) comparison line, keeping the forced splitting factor and the obstructions on record. Reopen only with a concrete candidate operator acting on the pinned source chart and compatible with the weighted edge diagram.

## 4. Attribution

Entries 426 (Zeta Cheng, motivation), 427 (ChatGPT, framework) and 428 (Codex, proofs and verification) are correctly separated. Historical entries are preserved.

## Decision

Approved for merge. v48 unchanged; Product Sieve remains paused; spectral bridge S2.
