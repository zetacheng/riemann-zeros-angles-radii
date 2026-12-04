# Round 139 · Joint image of two swapped observations

Use the two-row specialization of the Round 138 family with the two distinct rank-one indices \(\alpha,\beta\) furnished there. The raw tests on the two rows are \((\beta,\alpha)\) and \((\alpha,\beta)\), with the same place profile, degree, filling charge, directions and occupied frames. Fix the indices throughout the argument. Write \(K=\iota(\mathbb C)\), \(R=K\cap\mathcal O_{\mathbb C_p}\). Divide the observed vector by the exact common \(k=(p\varpi)^B\) from the chain rule. Working in \(R^2\) after this division avoids a domain ambiguity if a chosen \(\varpi\) is outside \(K\). Let
\[
 N_1=\{(a_f,b_f):f\in\mathcal L_1^{(1)}\}\subset R^2,
 \qquad a_f=\alpha!f_\alpha^0,\quad b_f=\beta!f_\beta^0.
\]
Write \(A=\operatorname{pr}_1 N_1\), \(B_1=\operatorname{pr}_2 N_1\), \(J_1=AB_1\), and \(\mathfrak d=(ab'-a'b:(a,b),(a',b')\in N_1)\). The subscript in \(B_1\) distinguishes the coefficient ideal from the degree \(B\) of the charts.

**Exact reduction, subject to the source-formalization gate.** Using the reviewed written signed-generator tensor law, each individual admissible rank-two Heisenberg generator is the product of two admissible rank-one generators, by splitting its adelic translation into coordinates. Conversely each pair of rank-one generators occurs, since the p-integrality condition for shifts is componentwise. Bilinearity gives the same description using pairs from \(N_1\). Consequently the normalized image is the \(R\)-span of \((ba',ab')\) over all such pairs. This argument needs the tensor law for **all** source generators, rather than just a finite construction of witnesses. [Round 138 tensor proof](round138-actual-diagonal-witnesses.md)

For odd \(p\), the image is swap-invariant, and the two idempotents averaging the identity with the swap split it over \(R\). Its antisymmetric coefficient ideal is \(\mathfrak d\) since \(2\) is a unit. The symmetric coefficient ideal equals \(J_1\). Indeed it contains all \(ab\) and \(a'b'\), by taking identical columns, as well as \((ab'+a'b)/2\). If the valuations of the two cross-products differ, the sum attains their minimum. If both are nonzero with equal valuation \(w\), the product of the two diagonal products has valuation \(2w\), so at least one diagonal product has valuation at most \(w\). In a valuation domain a coefficient with valuation \(\ge v(x)\) lies in \(xR\). Thus every cross-product lies in the symmetric ideal. Zero cross-products need no consideration. The reverse inclusion follows from the product formula. This proves
\[
 k^{-1}M=J_1(1,1)\oplus\mathfrak d(1,-1)
        =\{(x,y)\in J_1^2:x-y\in\mathfrak d\}.
\]
There is no additional index from the split since the base-change determinant is \(-2\). This formula distinguishes independent scalar constraints from a coupled constraint: the best coordinatewise box is \(J_1^2\), and the image fills it precisely when \(\mathfrak d=J_1\). Full field rank follows from \(\mathfrak d\ne0\) for the independently chosen indices. Surjectivity over \(R\) additionally needs \(J_1=\mathfrak d=R\). This is an ideal identity with a criterion for a restriction. Strictness of these ideals is a separate arithmetic question.

## Optimal simultaneous depth and finite precision

Since \(\mathfrak d\subseteq J_1\), a normalized box \(I_t^2\) lies in the image exactly when \(I_t\subseteq\mathfrak d\). One direction comes from the formula, and the converse tests a point on an axis. The normalized infimum of simultaneous depths is
\[
 t_*=\inf_{(a,b),(a',b')\in N_1} v_p(ab'-a'b)
     =\inf_{\text{pairs of signed rank-one generators}} v_p(ab'-a'b).
\]
Bilinearity and the ultrametric inequality prove the second equality. It is an attained cut endpoint exactly when the ideal includes a coefficient of valuation \(t_*\). For the rational value group of \(K\simeq\overline{\mathbb Q}_p\), if \(t_*\) is not a value, \(I_{t_*}=I_{>t_*}\), so containment at that real threshold holds without a witness exactly at \(t_*\). If it is a value but the ideal is open at that cut, containment holds only at larger thresholds. The charged threshold shifts by \(v_p(k)\) in the scaled field.

Every nonzero ideal of \(R\) contains a valuation ball and therefore is open and closed in \(R\)'s valuation topology. Its closure in \(\mathbf C_p\) has the same valuation cut, including the endpoint condition: use density of \(K\) to approximate a nonzero point by points of its exact valuation. The split formula then describes the closure in \(\mathbf C_p^2\) as well. At an equal finite precision \(h\), reduce the two split ideals to their images in \(R/I_h\); the split matrix and its inverse are integral. At separate precisions \(h_1,h_2\), take the two-coordinate reduction of \(J_1(1,1)\oplus\mathfrak d(1,-1)\), with ambiguity set given by \(s+t\in I_{h_1}, s-t\in I_{h_2}\). The cylindrical error product need not diagonalize under the split. Equivalently, for representatives \(x,y\) find \(e_i\in I_{h_i}\) such that the adjusted pair lies in \(J_1^2\) and its difference lies in \(\mathfrak d\). This treats sharp finite-precision membership without completing or replacing the actual ring by a DVR. The normalized closure and image have the same finite reductions by density.

An explicit witness minor \(D_0\ne0\) gives \((D_0R)^2\subseteq k^{-1}M\subseteq J_1^2\subseteq R^2\). Reachability improves exactly if a generator pair has smaller minor valuation. Finding one unit minor proves total raw-coordinate saturation. To prove a genuine coupled restriction requires proving \(\mathfrak d\subsetneq J_1\) on actual generators, taking account of nonattainment. Neither case follows from Count or previous single-row saturation.
