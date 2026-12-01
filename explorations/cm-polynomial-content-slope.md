# Supersingular slope of the CM derivative content

## Notation and normalization

Fix either of the Round 104 curves, its differential \(dx/(2y)\), and its complex period lattice \(\omega\mathcal O_K\). Let \(w=|\mathcal O_K^\times|\), \(n\ge4\), \(w\mid n\), \(r=n-2\). Put \(u=x^{w/2}\) and \(P_n(u)=\wp^{(r)}\). Applying
\[
 (4x^3+4Ax+4B)\partial_x^2+(6x^2+2A)\partial_x
\]
to \(x\) exactly \(r/2\) times recovers this polynomial and its native coefficients. Put \(t_{p,n}=\min_{j\ge1}v_p([u^j]P_n)\). In the nontrivial component the constant term cancels, \(\lambda^{-n}\) is a local unit for \(p\nmid N(\lambda)\), and the factor \(wn/c_K^n\) contributes exactly \(v_p(n)\) at odd \(p\). The \(\Gamma(n)\) normalization divides by \(n\); the Round 104 normalization uses \(n!\). The complex period is already accounted for by evaluation on this fixed model. [Twist formula](cm-tame-twist-selector-models.md)

Let \(B_n\) be the invariant-differential Bernoulli–Hurwitz number, i.e. the constant term of \(\wp^{(r)}(z)\) at its origin is \(B_n/n\). With the conventions here \(H_n=2^{-n}B_n\) on the Gaussian curve, and these have the same odd-prime valuation. At good inert \(p\), write \(Q=p^2\), \(\gamma_p=p/(Q-1)\).

## Two-sided comparison theorem

**Written theorem.** For the stated Gaussian and \(-7\) curves at every odd good inert prime,
\[
 \boxed{\qquad \lceil\gamma_p(n-2)\rceil-1
             \ \le\ t_{p,n}\ \le\ v_p(B_n)+1 .\qquad}
\]
The upper estimate is vacuous if \(B_n=0\). The two estimates arise from different information.

**Lower estimate from the formal group.** Over the unramified quadratic local field the good supersingular CM formal group is integrally isomorphic to the height-two Lubin–Tate group, with a unit change of first derivative allowed. The differential logarithm \(z\) therefore differs from the Lubin–Tate logarithm by a unit scale. Bannai–Kobayashi, Proposition 3.5, gives for \(k\ge1\) the valuation lower bound for the \(r\)-th derivative at 0 of \(\exp_{\mathcal G}(z)^k\) by
\[
 \gamma_pr+\min_{k\le i\le r}\{v_p(i!)-\gamma_pi\}.
\]
Here their period has valuation \(\gamma_p\). The estimate permits any integral parameter, with the interval extremum as in their statement. The derivative is zero when \(k>r\). For any \(i=Qa+b\), \(b=pu+v\), \(0\le u,v<p\), Legendre's formula gives the identity
\[
 v_p(i!)-\gamma_pi=(1-\gamma_p)a+v_p(a!)
                      -\frac{u+pv}{Q-1}\ge -1 .
\]
Thus for any integral formal germ \(h\), the \(r>0\) derivative of \(h(\exp_{\mathcal G}(z))\) has valuation at least \(\gamma_p r-1\), since only \(1\le k\le r\) contributes. The estimate persists under unramified coefficient extension. For any point of nonzero reduction, substitute the integral germ for the affine coordinate \(x\) translated by that point. Translation takes the formal neighborhood of the identity into the affine locus, so the germ is integral. The invariant differential identifies its logarithmic derivative with \(d/dz\), making this derivative precisely \(P_n(u)\) evaluated at the point. Every affine point of the algebraic closure of the residue field lifts over an unramified extension by smoothness, and the values of \(u=x^{w/2}\) range over that algebraic closure. If a coefficient of \(P_n\) had valuation below \(\lceil\gamma_p r\rceil-1\), dividing by the lowest coefficient valuation would give a nonzero polynomial whose reduction vanishes at all such \(u\). This is impossible. In fact the lower bound holds also for the constant coefficient. The argument uses integrality of translated germs and a differential estimate, rather than a value or congruence for a single Hurwitz number. [Bannai–Kobayashi, Proposition 3.5, §5 Lubin–Tate identification and Lemma 5.7](https://arxiv.org/html/0804.4338v3)

**Upper estimate from two conjugate CM traces.** For any nonzero CM integer \(b\) prime to \(p\), absolute convergence of the weight-\(n\) lattice sum gives
\[
 \sum_{T\in E[b]}\wp^{(r)}(z+T)=b^n\wp^{(r)}(bz).
\]
Comparing constant Laurent terms after removing \(T=0\) gives
\(\sum_{T\in E[b]\setminus0}P_n(u_T)=(b^n-1)B_n/n\).
The corresponding formula for \(\bar b\) has the same number of summands because \(N(b)=N(\bar b)\). Subtract the traces. The constant term of the polynomial \(P_n\) cancels exactly, and every nonzero torsion coordinate in these two prime-to-\(p\) kernels is integral because its reduction is nonzero. The difference is therefore divisible by \(p^{t_{p,n}}\). Choose \(b=1+p\vartheta\), where \(\vartheta=i\) or \((1+\sqrt{-7})/2\). Then \(\vartheta-\bar\vartheta\) is a local unit, \(v_p(b/\bar b-1)=1\), and the binomial valuation in the unramified local field at odd \(p\) gives \(v_p(b^n-\bar b^n)=1+v_p(n)\). Thus
\[
 t_{p,n}\le v_p((b^n-\bar b^n)B_n/n)=1+v_p(B_n).
\]
The ideal from these traces need not determine the content at weights where the upper and lower estimates differ.

## Exact seeded classes and the unbounded residual

Round 103 proves \(v_p(B_n)=\gamma_p n-2\) at every Gaussian inert odd \(p\) on \((p^2-1)\mid n\), and at \(p=3\) on the corresponding \(-7\) progression. Then \(\gamma_p n\) is integral and \(0<2\gamma_p<1\), so the two bounds agree:
\[
 t_{p,n}=\gamma_p n-1,\qquad
 v_p(n)+t_{p,n}-\gamma_p n=v_p(n)-1.
\]
In particular \(n=(p^2-1)p^h\) is permitted and has residual \(h-1\), unbounded at fixed \(p\). The *untwisted* valuation has constant residual \(-2\) on that sequence. The corrected twist content depth in \(\Gamma(n)\) normalization, \(t_{p,n}\), instead has constant residual \(-1\) there. Hence the unbounded discrepancy for \(n!\) is exactly the index contribution. It is a different result from the Round 103 unbounded **floor** residual at \(p^{2h}-1\), where \(v_p(n)=0\). The all-weight two-sided bound is proved above. A general two-sided \(O(1)\) content estimate in \(\Gamma(n)\) normalization off the seeded classes remains unresolved. [Round 103 seeded valuations](round103-hurwitz-sharpness-audit.md)

At odd good \(p>n\), the leading coefficient \((n-1)!\) is a unit and the recurrence has integral coefficients, so \(t_{p,n}=v_p(n)=0\). That is the large-prime regime of the unit selector. At inert small primes the lower bound can already have linear size in \(n\), so the large-prime argument does not apply. Exact recurrence checks through \(n=240\) on four inert primes per field give \(t_{p,n}-\lfloor\gamma_p(n-2)\rfloor\in[0,1]\) in those scans. The observed interval is a finite result and is not used in the proof. [Reproducible tests](../scripts/round105_common_return_tests.py)
