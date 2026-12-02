# A Frobenius step across two different groups

Start with a height-two formal group \(G\) from the pinned elliptic curve. In characteristic zero its integral CM ring acts by scalar multiplication after applying the formal logarithm. In the supersingular special fibre, new endomorphisms appear. The quaternion uniformizer exchanges the two CM actions instead of commuting with them, so it cannot be the reduction of an endomorphism of this fixed lift.

A deformation parameter chooses a group law. Its fibre parameter describes a point near the identity of that group. The pinned \(\varpi\) rescales the additive argument and has the valuation of nonzero \(p\)-torsion coordinates. It is not a coordinate on the deformation base. A framed moduli point additionally remembers a map from the special fibre. Changing that frame with a quaternion uniformizer changes its height without producing a self-map of the original characteristic-zero group.

There is an actual way to factor \([p]\). Choose a line \(H\) among the \(p\)-torsion points after allowing a field extension:
\[
 G\quad \xrightarrow[\ v(f')=1/(p+1)\ ]{f_H}\quad
 G/H\quad \xrightarrow[\ v(g')=p/(p+1)\ ]{g_H}\quad G .
\]
The degree is \(p\) at each step and the derivative valuations add to one. The middle group has a smaller CM order, since the full unramified quadratic ring does not preserve a line in its two-dimensional residue action. This is why factoring through a different group is possible even though the quaternion uniformizer cannot lift on the fixed group.

An ordinary Taylor coefficient can be transported by substituting the isogeny series. The marked Hecke estimate needs more: the normalized theta section, the two labels and their degrees in each coupling, the source lattice, and the edge restrictions. The quotient has no verified transport for those objects. The pinned odd-layer Frobenius congruence continues to account for the actual partner coupling.

[Preliminary tests](round119-preliminary-falsification-tests.md) · [Valuation calculation](formal-group-isogeny-valuation-transport.md) · [What stopped](deformation-graded-jet-compatibility.md)
