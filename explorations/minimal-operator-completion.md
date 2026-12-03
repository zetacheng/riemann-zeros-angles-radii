# Completeness and the cost of reversing scale

| Target | What the intrinsic generators supply |
| --- | --- |
| Full affine state monoid | Rotation, scale and a minimal unit generating set suffice. Prefix-conditioned digit operations are an explicit enlargement to all depth-compatible maps. |
| Upper-triangular homogeneous algebra | Rotation and scale suffice over the local coefficient rings. |
| Full homogeneous algebra | The invariant first line is an obstruction. One external swap suffices algebraically but does not preserve the affine state slice. |
| Flag-preserving algebra in characteristic p | Over \(\mathbb F_p\) the intrinsic algebra is all of it at depth one. At higher depths repeated positive tame degrees obstruct it. |
| Depth-preserving free-state algebra | Contains the full flag-preserving algebra in characteristic \(p\). Where \(K_j\) omits intermediate powers, its stabilizer contains maps sending a basis monomial \(t^i\) to a lower degree within the same depth layer. Such maps cannot be intrinsic. At depth one \(p=2\) the depth flag coincides with the full flag and there is equality. |
| Full free-state algebra | Augmentation is a nontrivial obstruction for \(n>1\). One external \(E_{00}\) in the state basis suffices, since rotation on the left and right then provides all units. The intrinsic algebra needs at least one additional operator for this target. |

The reverse of multiplication by \(p\) is \(Q=D^t\) in the state basis. For \(k\ge1\), \(DQ\) multiplies each image-state basis vector by \(p\) and kills other inputs, while \(QD\) sums the translates by the kernel. A projection by average costs \(v_p(p)=1\) on the integral lattice. Since \(D^k=P_0\), adjoining \(Q\) adds \(Q^k=P_0^t\), and \(P_0Q^k=n E_{00}\) with \(n=p^k\). After inverting \(p\), exactly one additional reverse generator suffices for full matrix generation. If \(p\) is nonunit, reducing at a maximal ideal containing \(p\) gives the obstruction below. Thus over the local integral coefficient ring reverse branching does not achieve full completeness by this alphabet. The displayed construction of a single state matrix unit by \(P_0Q^k\) and dividing has a \(k\)-digit denominator. This is the cost of that construction, not a claim that every possible matrix unit needs the same cost.

In characteristic \(p\) the reverse actually preserves the full augmentation-power flag at fixed depth. In the \(X\)-basis it extracts exponents divisible by \(p\), divides them by \(p\), then multiplies by
\[
 1+X^{n/p}+\cdots+X^{(p-1)n/p}=t^{n-n/p}.
\]
Writing \(r=pa+b\), \(0\le b<p\), use \(t^r=(X^p-1)^a(X-1)^b\); only the constant of the last factor survives extraction. Therefore
\[
 Q(t^r)=(-1)^b t^{n-n/p+a}.
\]
The target order is at least \(r\), with equality only at \(r=n-1\). In particular its image is \(F^{n-n/p}\), its image on the socle line is nonzero, and reduction to the next smaller depth kills the whole image there, whereas the smaller reverse operator is nonzero. Thus fixed-depth preservation does not repair the reverse-depth obstruction. The same full-flag obstruction survives adjoining reverse rotations and unit multipliers, since those transposes are inverse permutations. This supplies an integral impossibility to full endomorphisms even though the algebra is complete after division. Over characteristic zero, the earlier Round 131 example \(e_0,e_p\) at depth two still reduces to the distinct columns \(p e_0,p e_1\).
