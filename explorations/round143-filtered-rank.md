# Round 143 · Filtered rank and scaling

The [simultaneous upper witness](round143-cross-tooth-independence.md) and the [raw remainder estimates](round143-cross-tooth-structure.md) give two boxes for the actual observation module \(M_{\rm raw}\subseteq R^{1+2N+M}\). With \(I_t=\{z\in R:v(z)\ge t\}\), the box thresholds are
\[
s^-=(u,(u+\epsilon)^{[N]},(u+2\epsilon)^{[M]},(u+2+2\epsilon)^{[N]}),\qquad
s^+=(u,(u+1)^{[N]},(u+2)^{[M]},(u+4)^{[N]}).
\]
An integral unitriangular chart takes the image into the box with thresholds \(s^-\). A possibly different integral unitriangular chart takes the finite witness span onto the box with thresholds \(s^+\). Thresholds in the value group give boxes with principal individual factors. No single chart equating the upper and lower boxes has been established.

For the full actual image, at a value \(t\) choose \(z_t\in R\) with \(v(z_t)=t\) and reduce \(z_t^{-1}(M_{\rm raw}\cap z_tR^m)\) modulo \(\mathfrak m_R\) to obtain \(V_t^{\rm raw}\). An invertible integral chart preserves its dimension. For a diagonal box the residue dimension at \(t\) counts thresholds \(\le t\), since a coordinate of baseline \(s_i\) can represent a residue exactly when \(t\ge s_i\). Inclusion into the two boxes therefore yields
\[
\#\{i:s_i^+\le t\}\le \dim_k V_t^{\rm raw}
\le\#\{i:s_i^-\le t\}.
\]
In particular it is zero below \(u\), exactly one for \(u\le t<u+\epsilon\), and full for \(t\ge u+4\). At \(t\ge u+1\) it is at least \(1+N\), and at \(t\ge u+2\) it is at least \(1+N+M\). The remaining intervals are given by the displayed envelope, with no exact transition or endpoint claimed where it is not forced by both sides.

After projection normalization by the actual values at \(f_*\), the same argument uses box thresholds \((0,\epsilon^{[N]},(2\epsilon)^{[M]},(1+2\epsilon)^{[N]})\) and \((0,1^{[N]},2^{[M]},3^{[N]})\). Thus the maximal-ideal rank of the normalized image is exactly one. In a fixed integral chart a covector vanishes on the actual sliced image precisely when it belongs to its annihilator. Membership in the span of the established covectors supplies one way to prove this. Equivalence requires that this span already be the full annihilator. The proof does not assert such completeness at the unresolved thresholds.

Rational Weil rotations act on the image by their diagonal unit eigenvalues. They preserve each valuation slice, and on the selected family all characters reduce to the same trivial character. For principal rotations the first differences on the original rows are divisible by \(p\), and on the first-Frobenius rows by \(p^2\). This gives an integral invariant filtration and actual moment witnesses, without a decomposition into integral character summands.

## Scaling in the number of teeth

The unmixed rows can be chosen for any \(N\le |G|\). In particular with the constant and first-partner rows alone the raw determinant gap is between \(N\epsilon\) and \(N\), and the actual fraction-field rank is \(1+N\). This follows by projecting the first-difference witness and retaining the common constant. Their raw baselines are all \(u\). For any \(u<t<u+\epsilon\), the projection box has \(1+N\) directions and the actual raw sliced image has one, yielding an exact rank deficit \(N\). This is a threshold statement before adding any first-Frobenius or higher-partner direction. It holds within one full orbit up to its length and across full orbits.

For mixed rows, an induced matching of starting teeth can be chosen on each full cycle by taking every third tooth up to \(\lfloor o/3\rfloor\) choices. The wrap gap is at least three, and different cycles do not interact. Thus one may choose \(N\le (|G|/o)\lfloor o/3\rfloor\) with all \(M=\binom N2\) pairs eligible. These mixed rows also have baseline \(u\), although their degree exceeds the first-partner degree. They give \(M\) independent additional pivot constraints at raw height \(u+2\epsilon\). Already at \(u<t<u+\epsilon\), the deficit versus the raw scalar projection box is \(N+M\), since the first-Frobenius baseline lies above that interval. This quadratic count is a result of the specified optional observation family and finite support condition. It concerns the actual joint image, and does not predict how many of these directions are present in a global filling or any Schur observation sequence. [Cost curves](round143-effective-cost.md)
