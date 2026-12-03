# Inertia descent and its precision obstruction

Fix the reviewed compatible inert domain and a choice of two compatible lifts with the same full residue-field Frobenius. Write \(\widetilde\sigma_p=\eta\sigma_p\), with \(\eta\) in inertia. Equality of the two transported residue observations is understood after the common indexing is identified, with each chart and reference transported along its own lift. The reverse-row thresholds agree since both lifts are isometries. By the reviewed covariance, equality at a coefficient threshold \(r_i\) is equivalent to
\[
 (\eta-1)\sigma_p(x_i)\in I_{r_i}
\]
for that observed integral coefficient \(x_i\). For the determinant replace \(r_i\) by \(h\) and \(x_i\) by \(S_c\). No independently fixed-chart equality is implicit in this criterion. For a chosen compatible subgroup, the coordinatewise preimage of its fixed residue classes is the maximal subset for this observation and comparison. For the determinant it is the preimage for that single scalar row. These preimages are additive and linear over fixed integral scalars. On fixed finite unramified coefficient fields they give exact equality. No general assertion puts the actual chart coefficients, normalized periods, or the entire vacuum scalar in such a field.

## Arbitrarily shallow movement by any nonidentity inertia element

Let \(R=\iota(\mathbb C)\cap\mathcal O_{\mathbf C_p}\). Under a compatible lift, the image field is stable and algebraically closed. It is dense since it contains the algebraic closure of \(\mathbb Q\) inside \(\mathbf C_p\), which is dense by approximation of polynomials defining algebraic points over \(\mathbb Q_p\). Thus any nonidentity continuous isometry \(\eta\) moves some \(a\in R\), after multiplying by a rational power of \(p\) if necessary to make it integral. For integral \(x,y\) the binomial theorem gives
\[
 v_p(x^p-y^p)\ge F(v_p(x-y)),\qquad F(t)=\min(pt,1+t).
\]
For each \(n\) take \(b_n\in R\) with \(b_n^{p^n}=a\). If \(v_p(\eta b-b)\ge\epsilon\) for every \(b\in R\), iteration gives \(v_p(\eta a-a)\ge F^{\,n}(\epsilon)\) for every \(n\). For \(\epsilon>0\), these iterates eventually grow by \(1\) at each step, a contradiction. Thus
\[
   \inf_{b\in R,\ \eta b\ne b}v_p(\eta b-b)=0.
\]
For inertia each individual positive-valuation difference is consistent with trivial residue-field action. There is no uniform positive lower bound. In particular the \(\sqrt p\) witness of Round 136D gave a concrete depth \(1/2\), and the stronger obstruction also holds for a fixed nontrivial inertia difference at arbitrarily small depth. The preliminary rescaling of \(a\) uses an integer power of \(p\), which \(\eta\) fixes.

## Consequence on the actual admitted module

Let \(s=\sigma_p(S_c(f))\) at a nonzero test and let \(h>v_p(s)\). If \(\eta(s)-s\notin I_h\), the test already distinguishes the lifts. Otherwise choose \(b\in R\) with \(v_p(\eta b-b)<h-v_p(s)\). Then
\[
 \eta(bs)-bs=\eta(b)(\eta(s)-s)+(\eta b-b)s\notin I_h.
\]
The first term has valuation at least \(h\) and the second less than \(h\). The datum \(\sigma_p^{-1}(b)f\), using the embedded complex scalar, is admitted by scalar stability. The scalar multiplication law holds for the normalized determinant and for every integral-factor coefficient at fixed reference. Thus this is an obstruction on the actual module, with the same two charts/lifts for the two data. Every full \(R\)-submodule on which both lifts give equal observations has zero image at that precision, coefficient by coefficient. Conversely this vanishing of observations suffices. This characterizes descent on full scalar-stable submodules and rules out a nonzero quotient of this form at any meaningful threshold. It does not exclude a non-\(R\)-linear restricted family. Nor can a chart-only unit normalization remove the obstruction. If \(\mu\eta(s)\equiv s\bmod I_h\) for a chosen unit \(\mu\) independent of \(f\), then \(\mu\eta(bs)-bs=\eta(b)(\mu\eta(s)-s)+(\eta b-b)s\) gives the same contradiction.

## Which choices are involved

The ratios of the separately chosen period corrections are units, and on composition they are the scale coboundary computed in Round 136D. For two lifts, comparison with the composite of an inertia witness and the first lift also includes the central Weil correction described in the composition theorem. Its vacuum scalar is a unit determined by finite values. Neither identity forces the periods or the vacuum scalar individually to be inertia-fixed. The directional matrices and charged reference coefficients transform entrywise, with the same places since inertia fixes the unramified label field. Fixed classes of the *observations* require the threshold test above; comparing arbitrary separately chosen fixed references would also require their explicit charged correction. Unit normalization at the chart level cannot change the scalar obstruction.

## Finite coefficient budgets and fixed classes

On a finite Galois extension \(E/K_p\) with unramified part \(E_0\), let \(\pi_E\) be a uniformizer, \(e=e(E/K_p)\), and \(i_E(\eta)=v_E(\eta\pi_E-\pi_E)\) in integer uniformizer units for nonidentity inertia restriction. Every element of \(\mathcal O_E\) has a convergent digit expansion with representatives in \(\mathcal O_{E_0}\) fixed by inertia. For \(a\in\pi_E^k\mathcal O_E\), subtraction termwise and the difference of \(j\)-th powers give
\[
 v_p(\eta a-a)\ \ge\ \frac{i_E(\eta)+\max(k-1,0)}{e}.
\]
At \(k=0\) the uniform estimate is sharp at \(\pi_E\). Applying this to every inertia restriction gives a sufficient restricted budget at the separate precision thresholds. For a non-Galois coefficient field one may use its finite Galois closure. The exact fixed field in the completion for the full inertia group is the completion of the maximal unramified field by Ax–Sen–Tate. At finite precision, fixed residue classes can be larger than the reductions of that fixed field.

For example, let \(E=E_0(\pi_0^{1/e})\) with \(\mu_e\subset E_0\) and \(p\nmid e\), where \(\pi_0\) is a uniformizer of \(E_0\) and \(E_0/K_p\) is unramified. In the expansion \(\sum_{0\le j<e} a_j\pi_0^{j/e}\) the fractional valuations are distinct across nonzero summands. A generator acts on the \(j\)-th by an \(e\)-th root of unity, and its difference from one is a unit for \(j>0\). A residue class is inertia-fixed at depth \(h\) exactly when every \(j>0\) term has valuation at least \(h\). In contrast, \(x=p^{1/p}\) in a wild extension is fixed modulo \(I_h\) by full inertia for \(h\le 1/p+1/(p-1)\), since its conjugates differ by multiplication by \(p\)-th roots of unity. For \(h>1/p\) it has no unramified representative at that precision. These examples concern coefficient fields. An independently unramified realization of a positive-degree tested family on a fixed source chart remains a separate condition.
