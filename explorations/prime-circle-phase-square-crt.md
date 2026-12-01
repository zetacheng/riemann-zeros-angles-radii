# Prime circle phase and CRT decoding

Let \(S=\{p\le N:p\text{ prime}\}\), \(Q=\prod_{p\in S}p\), \(k=|S|\), \(q_p=Q/p\), \(B=\sum_p q_p\), and \(e(x)=\exp(2\pi i x)\). Use Euclidean remainders \(r_p(n)\in[0,p)\) for all integers. For \(0<r_p(n)<p\), the sine in the chord formula is positive, hence the normalized phase is \(i e(r_p(n)/(2p))\). Its branch angle lies in \((\pi/2,3\pi/2)\), at the discrete points with \(1\le r<p\). The phase is \(p\)-periodic and reflection gives conjugation. At a zero chord normalization is undefined. Extend it by zero to \(\widetilde\psi_p\); the product \(F=\widetilde\Psi_N=\prod_p\widetilde\psi_p\) is \(Q\)-periodic, \(F(-n)=\overline{F(n)}\), and \(|F|^2=1_{(n,Q)=1}\). At \(S=\varnothing\), \(F=1,Q=1,B=0\).

## Two phase labels

On support let \(\ell(n)=\sum_p q_p r_p(n)\pmod{2Q}\). Then
\[
 F(n)=i^k e(\ell(n)/(2Q)),\qquad
 F(n)^2=(-1)^k e(Bn/Q).
\]
Indeed \(q_p(r_p(n)-n)\) is a multiple of \(Q\). Also \(B\equiv q_p\not\equiv0\bmod p\) for each tested prime, so \(B\) is a unit mod \(Q\). Decode from \((-1)^k F(n)^2=e(b/Q)\) by reading the exact root label \(b\bmod Q\), computing \(n\equiv B^{-1}b\bmod Q\), and reducing modulo every \(p\). An equivalent local formula is \(r_p(n)\equiv q_p^{-1}b\bmod p\). The modulus-1 case has the unique empty tuple. Equality of phases on support is equivalent to equality modulo \(Q\). This is an exact CRT reformulation; it does not give an efficient algorithm from approximate complex input.

Writing \(L(n)=\sum_p\lfloor n/p\rfloor\) also gives
\[
 F(n)=1_{(n,Q)=1}\ i^k e(Bn/(2Q))(-1)^{L(n)}.
\]
The exponential and sign can each change by \((-1)^B\) under \(n\mapsto n+Q\); the product is periodic. Thus the squared phase is the primitive additive character restricted to units, up to a constant. The original phase additionally chooses a sign above each squared phase.

## Resolution and spacing

If \(2\in S\), all labels are odd: the term \(q_2r_2\) is odd, and the other terms are even. Thus the unsquared phases have circular separation at least \(2\pi/Q\) between distinct values, sharpening the raw \(\pi/Q\) grid bound. This uniform lower bound is attained at \(Q=6\), with labels 5 and 7. For \(Q=1,2\) the support has one phase, so there is no two-point minimum. For the *squared* phase the whole image is the unit-root set, since \(B\) permutes the units; its gap histogram is the cyclic spacing of reduced residues, scaled by \(2\pi/Q\). For \(2\mid Q,\ Q>2\), its minimum is exactly \(4\pi/Q\) by oddness and the cyclic pair \(-1,1\bmod Q\). Squaring can fold gaps and does not give that lower bound for the original phases.

The exact unsquared gap distribution has a finite CRT algorithm. Form the support polynomial \(\prod_{p\in S}\sum_{r=1}^{p-1}X^{q_p r}\) in \(\mathbb Z[X]/(X^{2Q}-1)\); every entry is 0 or 1 by decoding. For its support \(D\), the multiplicity of a cyclic gap of \(j\) grid steps is
\[
 \sum_{b\bmod 2Q}1_D(b)1_D(b+j)\prod_{s=1}^{j-1}(1-1_D(b+s)),\qquad 1\le j\le 2Q.
\]
Equivalently sort the labels and take successive cyclic differences including the wrap. The mean cyclic gap is \(2\pi/\varphi(Q)\). Label histograms for small wheels are tested exactly. For measured phase, error strictly less than half the minimum gap suffices for nearest-label decoding (with the labels available); reading the squared character on the unrestricted \(Q\)-grid suffices with squared-angle error \(<\pi/Q\). Resolution on a grid of size comparable with \(Q\) calls for \(O(\log Q)\) bits of absolute precision. Approximate equality is not an exact zero or phase-label test.

[Round 116 geometry](prime-circle-product-sieve.md) · [Fourier of the squared phase](prime-circle-phase-fourier-analysis.md)
