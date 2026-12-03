# The charged jet descent test

In the fixed chart of Round 130, start with the integral span of finite Heisenberg translates of the normalized vacuum, with scale \(\delta\) and the condition that \(\delta x\) is integral above \(p\). The actual weak-chain input is restricted further by joint invariance, support and specified marks. Fix the jet rescaling, charged directions, conjugate-place labels, order \(B\) and filling. The map \(J_B\) uses Space.jetSeries, coefficient embedding, the chosen rescaling, directionSubst from the null frames, and homogeneous truncation. With all this fixed it is linear after scalar transport, and factorial weighting and projection to the selected multidegree are fixed linear operations. Across varying charts or extra chain restrictions one should instead use the admitted set with its observation fibres. [Source and theorem locations](actual-standard-datum-reconstruction.md)

For an operator \(T\) on a stable admitted domain, descent is equivalent to
\[
 J_B(f)=J_B(g)\quad\Longrightarrow\quad J_B(Tf)=J_B(Tg).
\]
Necessity follows by composing with the induced map and sufficiency defines the map by representatives. On a module this says \(T\ker J_B\subseteq\ker J_B\). For congruences at finite depth use the corresponding reduction kernels. On the source-specific spherical module the split correspondence away from \(p\) preserves the underlying integral standard-data intersection. It supplies no proof of the additional chain conditions after transport and no proof of the kernel condition for the fixed chart. The split action passes through the pinned lift via liftKernel_lift_heckeSplit under sphericity, which is upstream of this fixed charged coefficient map.

Scalar finite-gears \(P_a,Q_a\) do not have a typed action on this admitted domain. Reverse depth non-descent is a counterexample on scalar residue gears and cannot itself be used as a counterexample for the actual charged kernel. The actual flagged kernel comparison remains unavailable (Decision C). [Round 130 intertwining](hecke-charged-jet-intertwining.md)
