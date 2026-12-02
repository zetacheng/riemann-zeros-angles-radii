# Reserve stability under perturbation

Let \(A,E:V\to L\) be integral linear maps and \(K\subseteq L\) a submodule. If \(E(V)\subseteq K\), then
\[
(A+E)(V)+K=A(V)+K.
\]
Both directions follow from adding or subtracting \(E(v)\). No freeness is needed. In particular \(K=I_JL\) gives equality of the reserve-truncated images when the perturbation has precision \(N\ge J\) on the **original** lattices. Any finite DVR length of the resulting quotient stays equal; the equality also preserves a relative colength statement referring to those exact modules. [Lean proof](../lean/RiemannPadicLocalFlattening.lean)

An unchanged image does not control the gauge of a simultaneously changed tested lift. For example on \(R\), the image with reserve \(\pi^J R\) of \(A=0\) and \(A+E\) for \(E(x)=\pi^Jx\) is the same. As output maps the perturbed map fails the valuation lower bound \(J+1\) at \(x=1\). Ramification may also be relevant to allowable test inputs. If only an image presentation is perturbed while the final gauge and conditions are exactly the same on the identical submodule, estimates on that submodule do carry over. These are distinct uses.

In the exceptional branch the actual reserve is \(p^JL\) for \(J=\lceil2mfa/p\rceil\). The final common submodule uses the powered marked operator and a separate gauge proof for the reserve contribution. A coefficient congruence on a different scaled jet space establishes neither an error containment on this source module nor a gauge property on the actual lifts. [Pinned allocations](actual-arithmetic-loss-allocation.md)
