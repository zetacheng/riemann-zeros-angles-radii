# Round 125 · Independent review by Claude

*Reviewer: Claude (Anthropic, Claude Opus 5.5), 2 December 2026. Reviewed commit `c9b7326562f8463c5144561d51ae13348b9dcf0a` (PR #14), based on the v49 merge `af5f4c2`. Pinned upstream: `5b395ffb49b628e2f373f664a8160f4fbfb7e88c`.*

**Verdict: passes.** I found no mathematical error. There are two convention clarifications (§2) and one added observation (§5), which makes the reopening condition sharper. I agree with Decisions B (pinned complex interface), D (standard Fourier transport and direct parity) and C (M3 and RH relevance). Merge was not authorized in the PR, so the PR is left unmerged.

## 1. Checklist

| Item | Result |
| --- | --- |
| Theta characteristics | [✓] With \(\vartheta_{\alpha,\beta}(\tau)=\sum_n e((n+\alpha)^2\tau/2+(n+\alpha)\beta)\): <br>• \(S\): \(\vartheta_{\alpha,\beta}(-1/\tau)=(-i\tau)^{1/2}e(\alpha\beta)\vartheta_{\beta,-\alpha}(\tau)\). This is the standard rule. <br>• \(T\): I rechecked the increment \((n+\alpha)^2/2-(n+\alpha)(\alpha-\tfrac12)=n(n+1)/2-\alpha(\alpha-1)/2\), and \(n(n+1)/2\in\mathbb Z\). <br>• Span: the component span over \(j\bmod M^2\) has dimension \(\lfloor M^2/2\rfloor+1\), which is the number of orbits of \(j\mapsto-j\). Independence by distinct minimal exponents is correct. <br>• Odd \(N\): \(T\) sends \((0,0)\) to \((0,-\tfrac12)\), so closure needs \(M=2N\), giving dimension \(2N^2+1\). |
| Metaplectic action, \(M\) even | [✓] \(L=M\mathbb Z\) with \(Q(x)=x^2/2\) is even exactly when \(M\) is even. Its discriminant module is \(D\cong\mathbb Z/M^2\) with \(q_D(j)=j^2/2M^2\). The Gauss scalar is \(e(1/8)\): writing \(j=a+Mr\) and using \(e(r^2/2)=e(r/2)\), only \(a=M/2\) survives. I checked \((S_DT_D)^3=S_D^2\), \(S_D^2=-iR\) and \(S_D^4=-I\) numerically for \(M=2,4,6\). |
| Finite odd module | [✓, convention clarified in §2] I checked by direct substitution: <br>• \(U_aV_b=e(ab/N)V_bU_a\); <br>• \(T_qU_aT_q^{-1}=e(-q(a))V_{-a}U_a\), using \(2s\equiv1\); <br>• \((FT_q)^3=gR\) with \(|g|=1\), and \(g\) at odd prime powers as stated, for \(N=3,5,7,9,15,25\). <br>• Odd-order obstruction: \(PU^NP^{-1}=(-U)^N=-I\) contradicts \(U^N=I\) when 2 is invertible. Against the actual orbit: the Round 114 parity operator anticommutes with the place shift of even order \(n\), whereas the gear shift at level \(p^k\) has odd order, so they cannot be identified directly. The Lean statement `no_odd_shift_anticommutation` is the ring-theoretic form of this. |
| Newton basis and elementary divisors | [✓] I rechecked the proof by hand. <br>• The monic Newton basis \(P_j=\prod_{i<j}(X-\zeta^i)\) is unitriangular over \(\mathbb Z[\zeta]\). <br>• The evaluation matrix is lower triangular with diagonal \(D_j=\prod_{d=1}^j(1-\zeta^d)\), up to units. <br>• For \(x>j\), the differences \(x-i\) are \(j\) consecutive integers in \([1,N-1]\), and contain at least \(\lfloor j/p^l\rfloor\) multiples of \(p^l\). With \(p^{v}=1+\sum_{l\le v}(p^l-p^{l-1})\), each column has valuation at least that of its diagonal entry, so dividing by \(D_j\) gives an \(R\)-unimodular matrix. Hence the Smith form is \(\operatorname{diag}(D_j)\), with increasing \(E_j\). <br>• \(E_{N-1}=\sum_{l<k}p^l(p^{k-l}-p^{k-l-1})=k\varphi(N)\), so the largest divisor is \(k\). <br>• \(\sum_js_j=Nk/2\), checked against \(M\overline M=NI\). Examples: \(N=4\) gives \(s=(0,\tfrac12,\tfrac32,2)\); \(N=9\) gives total 9. <br>• No scalar \(c\) makes \(cM\) unimodular, since that would need \(v(c)\ge0\) and \(v(c)\le-k\). |
| Normalization, residue collapse and precision | [✓] These are kept distinct correctly: <br>• the \(N^{-1/2}\) normalization shifts every \(s_j\) by \(-k/2\); <br>• the residue rank is 1, since every entry reduces to 1; <br>• reconstruction loses exactly \(k\) at lattice precision; <br>• individual labels need resolution up to \(1/(p-1)\). |
| Torsion scales | [✓] \(v(1-\zeta_{p^k})/\rho=(p+1)/p^{k-1}\), never 1. Cyclotomic \(p\)-power torsion is height one, while the pinned formal group has height two. |
| Pinned one-curve map | [✓] Checked against `CM/Sigma/Basic.lean` and `AppellHumbertData.lean` at the pin: <br>• `hermitianForm l z = (π/A)·z·conj l`, `sections m = (m•H).thetaSpace (χ^m)`, `twistedTranslate m y = (m•H).thetaShift y` with `thetaShift a f z = exp(−(B a z + B a a/2))·f(z+a)`. <br>• With \(\omega_1=1\) (as in the report, after \(w=z/\omega_1\)) I evaluated \(s_j=g^NF_j\) numerically, truncating at \(|n|\le60\). Lattices tested: \(\tau=i\sqrt2\), \((1+i\sqrt7)/2\), \(0.3+1.1i\); all four half-characteristics; \(N=1,2,3,5\). <br>• Both period equations, \(\texttt{twistedTranslate}(N,a/N)s_j=e(\alpha a)e(aj/N)s_j\) and \(\texttt{twistedTranslate}(N,b\tau/N)s_j=e(-b\beta)s_{j+b}\) hold to relative error \(\le10^{-14}\) in every case. <br>• So the shift sign (\(F_j\mapsto F_{j+b}\), i.e. \(U_{-b}\) on coefficient functions) and both coefficient phases are as stated. The pinned \(\chi(\omega_i)\) are \(\pm1\): `sigmaSign` is \(-1\) on generators, and the Riemann phase with a half period is \(\pm1\). |
| First unproved interface | [✓] I confirmed against `standardData` (`IntegralVacuum.lean:407`), `exists_hasNormalForm_jetSeries` (`Divisibility.lean:186`) and `norm_jet_minorProd_le_of_isChargeExponent` (`Count.lean:583`). The integral finite-adelic lift is genuinely missing. The reports contain no M3 witness and no residue relation on the actual charged image. The definition of \(\mathscr J_B\) as a set (union over witnesses) is the correct quantifier form. |
| Classical background | [✓] <br>• Poisson, the Gaussian transform, the Mellin continuation (Riemann's second proof) with polar terms \(1/(s-1)-1/s\), and \(\Psi(u)\sim e^{|u|/4}\) are all correct. <br>• Radial additivity forcing \(E=cx^2\) is the Herschel–Maxwell argument; the classical attribution should name it. <br>• The \(|x|^r\) family test is correct: the true transform has strictly negative second derivative at 0, which the candidate lacks for \(r>2\), and for \(r=1\) the candidate is not differentiable at 0. |
| Lean | [✓] Three new theorems (determinant from orthogonality, constant-matrix action, odd-shift obstruction), all algebraic. CI run [46913656862](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/46913656862), re-dispatched by me on the PR branch, succeeded. On the **raw GitHub log** (the download worked for me), `audit_lean_axioms.py` reports **668** standard-axiom reports and no `sorryAx`. This is 665 plus the three new ones, so the count no longer rests on the local build alone. The PR-triggered and push-triggered runs also succeeded. |
| Scripts | [✓] `round125_gear_theta.py` passes at six primes and \(k=1,2\). All 28 round-numbered scripts from Rounds 100–125, plus the standalone note, the product sieve and the timestamp regression scripts, pass. Two of them (Rounds 104–105) needed `python-flint` installed in my environment. Figure scripts and `run_all.sh` regenerate paper outputs; they were not part of this review. |
| Preservation | [✓] `paper/` and `notes/` are byte-identical to `af5f4c2`. T3 and S2 are unchanged. |

## 2. Convention clarifications (not errors)

1. **Fourier sign.** The note says "the inverse positive-sign transform". The identities \(\mathcal F U_a=V_a\mathcal F\), \(\mathcal FV_b=U_{-b}\mathcal F\), \((\mathcal FT_q)^3=gR\) and \(S_D=e(-1/8)\mathcal F_{M^2}\) all hold for \(\mathcal Ff(y)=N^{-1/2}\sum_xe(-xy/N)f(x)\). I checked numerically that \((\mathcal FT_q)^3=gR\) **fails** with the positive sign. The note should display this formula explicitly.
2. **Classical attribution.** The quadratic-energy argument is the Herschel–Maxwell characterization of the Gaussian. The pinned one-curve basis is the classical level-\(N\) theta basis with the Heisenberg (Schrödinger) action. P2 is right for applying it to the actual pinned space, as the report already says.

## 3. Decisions

- **Decision B (pinned complex interface):** correct as scoped. It is complex-linear, depends on a period basis, and is a statement about one curve.
- **Decision D (standard Fourier basis and direct parity identification):** correct. Both obstructions are proved.
- **Decision C (M3, RH):** correct. Nothing in the round constrains the actual charged image. The local Count bound \(\gamma_pB-v_p(\pi_p)D-L_{\rm det}\), the inert precision threshold and the long-order remainder are unchanged.

## 4. Originality

- P0 for the theta, Weil and Fourier identities and the Mellin continuation.
- P1 for the Newton-basis proof of the elementary-divisor profile (the profile is a standard cyclotomic computation), the precision application and the gear presentation.
- P2 for the pinned one-curve comparison.
- No P3 or P4 claim is justified.
- Zeta Cheng's research direction (entry 467) is recorded separately and correctly. The exponential-self-preservation route leads, as the round shows, to the classical theta and Mellin construction of \(\Lambda(s)\).

## 5. An added observation: the level dichotomy

The round shows that standard Fourier transport at level \(p^k\) is not integrally invertible. Combined with the prime-to-\(p\) case, this gives a dichotomy that makes the reopening condition sharper.

- **Prime-to-\(p\) level \(\ell\).** \(|\det\mathcal F_\ell|^2=\ell^\ell\) (checked numerically for \(\ell=3,5,7,9,15\)) is a \(p\)-adic unit, so \(\mathcal F_\ell\) is unimodular over \(\mathbb Z_p[\zeta_\ell]\). A unimodular change of basis preserves the lattice, so it cannot create a residue relation on a fixed image or change any pairing valuation. Transport at this level is integral but valuation-neutral.
- **\(p\)-power level.** This is where the \(p\)-adic information lies, and by the round's theorem the transport loses exactly \(k\) and collapses residues to rank one. This is the \(p\)-adic form of the classical fact that Mumford's level-\(N\) theta structures exist only over \(\mathbb Z[1/N]\). At the inert prime the \(p\)-torsion of the supersingular reduction is infinitesimal, so there is no étale Heisenberg group to carry an integral Schrödinger action.

**Consequence.** A reopening through an integral adelic Heisenberg lift must use structure that is not the standard Schrödinger action at either kind of level. Examples are a canonical-subgroup or Dieudonné-type construction at \(p\), or a non-unimodular filtered lattice with its own interface. This is a heuristic narrowing for the Heisenberg route only. It is not a theorem that every integral model fails. The round itself makes no such claim, and I do not either.

## 6. Recommendation

- **Suspend the standard-gear-Fourier route,** as the round decides.
- **Reopening conditions:** the register's conditions stand (an integral admissible adelic generator, or a proved residue restriction on the actual image). §5 adds that the generator cannot be the standard Heisenberg action at prime-to-\(p\) level (valuation-neutral) or at \(p\)-power level (not integral).
- **Merge:** not authorized in the PR. Keep PR #14 open until the author authorizes.
