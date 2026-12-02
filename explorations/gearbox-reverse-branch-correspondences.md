# Reverse branches and depth

With columns indexed by inputs, let $P_a e_x=e_{ax}$ and $Q_a=P_a^t$. The two entries of a length-two path give
$$
 P_aQ_a e_x=|K_a|\,\mathbf1_{x\in aR}e_x,\qquad
 Q_aP_a e_x=\sum_{h\in K_a} e_{x+h},\qquad K_a=\ker M_a .
$$
The first sum sends every preimage back to $x$. The second lists exactly the solutions of $ay=ax$. A fibre average or an idempotent projection using these sums divides by $g=|K_a|$. On the local $p$-gear this introduces denominator valuation $\min(v_p(a),k)$; a unit coefficient in an unnormalized column makes this cost exact on the displayed integral basis.

Reverse branching is incompatible with basis pushforward under depth reduction. On $\mathbb Z/p^2\$ the targets 0 and $p$ both reduce to 0, but their reverse columns for $a=p$ reduce to $p e_0$ and $p e_1$ on $\mathbb Z/p$. Thus no depth-one linear operator makes that square commute over characteristic zero, even after dividing the two columns by $p$. On the profinite state space $px=y$ now has at most one solution, with existence requiring $y_p\in p\mathbb Z_p$. The finite top-digit ambiguity does not define an inverse system of reverse matrices with these transitions. This is a precise obstruction (Decision D) to that comparison, independent of any Hecke theory.
