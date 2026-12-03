# Prime-power layers and the second-layer test

Use the exact inert log component reviewed in Round 129. Write its one-curve coefficient at \(n_i=p+1+i(p^2-1)\) as \(p\eta_i\) with \(\eta_i\in R\). For the actual resolution let
\[
 M_n=\sum_j m_j L_j^n,\qquad L_i^{\rm res}=p\eta_i M_{n_i}.
\]
Additional integral scalar rescalings preserve all the divisibilities below. Since \(n_i=(p+1)(1+(p-1)i)\), \(v_p(n_i)\ge r\) exactly when \(i\equiv(1-p)^{-1}\bmod p^r\). In particular the \(r\ge1\) family starts at \(i\equiv1\bmod p\). These are degree channels, without any assertion that their scalar log coefficients have differing valuations.

**Actual Frobenius-power identity.** For \(n=p^r u\) one has \(M_n\equiv M_u^{p^r}\pmod p\). The residue ring \(R/pR\) can be nonreduced; this uses the freshman's dream there and \(m_j^{p^r}=m_j\bmod p\) for the integer multiplicities, without imposing Frobenius fixedness on the coefficients of the forms. Thus divisibility of the degree helps here because of the exact shape of the resolved moment. If \(u=p^e+1\) with \(e>0\) odd, the actual `ThetaProducts.piPrimeInt_dvd_sum_linearSeries_sub_coupling` (line 251) identifies \(M_u\bmod p\) with \(\Gamma_e\). Consequently every such **matched** logarithmic degree satisfies
\[
 L_i^{\rm res}\equiv p\eta_i\Gamma_e^{p^r}\pmod{p^2},\qquad
 L_i^{\rm res}(Z)\in p^2R[[\mathbf z]]\quad(n_i\le B).
\]
Indeed \(p^e+1\le n_i\le B\), so the actual Count cutoff selects \(e\), and `dvd_subst_coupling_directionSubst_of_charges` applies. This contains the reviewed first layer and also supplies higher ones, for instance \(e=3,r=0\) at \(i=p\) and \(e=1,r=2\) at \(i=p+1\). The remaining degrees with \(p\mid n_i\) are Frobenius powers of their own resolved moments, without a pinned constraint on those moments by this argument. No auxiliary Hecke relation enters the proof.

## The decisive second layer

Here \(n_2=2p^2+p-1\equiv-1\bmod p\), so it is not a Frobenius power of positive exponent. It is also not \(p^e+1\) for any odd \(e\) at odd \(p\). The source has no identity reducing \(M_{n_2}\) to a single \(\Gamma_e\). In fact the quadratic identity-resolution condition alone does not determine this polynomial modulo \(p\). In rank two over \(E\), compare the coordinate resolution with the vectors \((1,1)/2,(1,-1)/2\), each with multiplicity 2. Their Hermitian frame sum is exactly the identity, and all entries are integral above odd \(p\). Test a monomial using the independent \(x,y\) at one place (equivalently restrict other variables to zero for this coefficient). The second resolution contributes to \(x^{2p^2}y^{p-1}\) the residue
\[
 4\,2^{-n_2}\binom{n_2}{p-1}=1\bmod p
\]
by Lucas and \(n_2\equiv2\bmod(p-1)\); the coordinate resolution contributes zero. This uses genuine resolution arrays but neither asserts they describe the same actual admitted vector nor supplies an M3 witness. It refutes trying to identify the unrestricted second resolved moment from the frame identity alone.

Scalar depth, frame arithmetic, charged suppression, selected multidegree, and mixed-channel cancellation are separate tests. The reviewed \(d=7\) controls at \(p=3,5,13,19\) already have log scalar depth two at \(n_2\), independently of Hecke theory. No uniform scalar upgrade, charged vanishing, selected-block exclusion or cancellation for \(L_2\) is proved. The prior \(p=17\) cancellations remain exact reviewed observations without a new prediction. The separate \(d=230999\) chart was not evaluated.

**Round 136 scope correction.** The two rank-two arrays above by themselves check the single-place identity only. For the pinned cyclotomic field the source resolution is over all place/coordinate pairs. Round 136 tensors those arrays with a complete cyclotomic trace frame and gives a different explicit mixed monomial that distinguishes the full-place moments modulo \(p\). The conclusion about the insufficiency of IsResolution holds with that proof. [Full-place reconstruction](intertwiner-kernel-and-faithfulness.md)
