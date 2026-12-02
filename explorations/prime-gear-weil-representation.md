# Characteristics, the metaplectic action and the finite gear group

All square roots in the upper half-plane use the indicated holomorphic branches, with \((-i\tau)^{1/2}=1\) at \(\tau=i\). Write \(e(x)=e^{2\pi ix}\).

## Rational characteristics

From the defining sum and Poisson summation,
\[
 \vartheta_{\alpha,\beta}(-1/\tau)
   =(-i\tau)^{1/2}e(\alpha\beta)\vartheta_{\beta,-\alpha}(\tau),\qquad
 \vartheta_{\alpha,\beta}(\tau+1)
   =e(-\alpha(\alpha-1)/2)\vartheta_{\alpha,\beta+\alpha-1/2}(\tau).
\]
For the first identity apply the Gaussian transform to \(f(x)=e^{-\pi i x^2/\tau}e(\beta x)\) and use \(\sum_n f(n+\alpha)=\sum_m e(m\alpha)\widehat f(m)\); reflecting the resulting summation gives \((\beta,-\alpha)\). For the second, subtract the candidate linear increment \((n+\alpha)(\alpha-1/2)\) from \((n+\alpha)^2/2\), leaving \(n(n+1)/2-\alpha(\alpha-1)/2\). Reducing characteristic lifts contributes \(\vartheta_{\alpha+r,\beta+s}=e(\alpha s)\vartheta_{\alpha,\beta}\) for integers \(r,s\).

Here is the actual dimension of the characteristic constants. For denominator \(M\), split \(n+\alpha\) modulo \(M\mathbb Z\) into \(j/M\), \(j\bmod M^2\), obtaining component sums
\[
 \Theta_j(\tau)=\sum_{x\in M\mathbb Z+j/M} e(\tau x^2/2).
\]
For each \(\alpha=a/M\), taking \(\beta=b/M\) gives the \(M\)-point character transform in \(j=a+Mr\), with an extra factor \(e(ab/M^2)\) for each \(b\). Inverting that finite transform gives exactly the span of the \(\Theta_j\). The only component relations are \(\Theta_j=\Theta_{-j}\): one representative per pair has a distinct smallest exponent \(\min_{x\in M\mathbb Z+j/M}x^2/2\), so a linear combination vanishing identically must have zero coefficient at the smallest such exponent among its nonzero coefficients. Thus dimension is \(\lfloor M^2/2\rfloor+1\), with all relations in the original family obtained by the invertible splitting and the pair relations.

For odd \(N\) the denominator \(N\) labels fail closure under \(T\), already at \((0,0)\). Its **span** is also not closed: on resolving \(j\bmod N^2\), the \(j=0\) component after \(T\) has coefficients alternating on \(x=Nn\), whereas every component other than \(j=0\) is supported at distinct squared exponents (equality requires \(x'=\pm x\)). The original \(j=0\) component has constant coefficients before \(T\). Enlarge to \(M=2N\), yielding dimension \(2N^2+1\). This is the constant-at-\(z=0\) span, distinct from the \(N\)-dimensional degree-\(N\) Jacobi section space with a variable \(z\).

## Metaplectic action

For \(M\) even the lattice \(L=M\mathbb Z\) with form \(xy\) is even, with discriminant module \(D=(M^{-1}\mathbb Z)/(M\mathbb Z)\simeq \mathbb Z/M^2\) and \(q_D(j)=j^2/(2M^2)\bmod1\). The \(T\) action on components is diagonal \(T_D=e(q_D)\). Poisson gives \(\Theta_j(-1/\tau)=(-i\tau)^{1/2}M^{-1}\sum_h e(-jh/M^2)\Theta_h(\tau)\), where the sign can be reversed on these even components. For the lift with square root \(\sqrt{\tau}\), its constant matrix is \(S_D=e(-1/8)\mathcal F_{M^2}\). The exact finite relation below gives \((S_D T_D)^3=S_D^2\), \(S_D^2=-i R\) for \(R f(x)=f(-x)\), and \(S_D^4=-I\). Indeed the Gauss scalar for \(D\) is \(e(1/8)\): in \(j=a+Mr\), the sum over \(r\) is multiplied by \(e(r(a/M+1/2))\) and only \(a=M/2\) survives. These are the central actions of the indicated metaplectic lifts; on the theta constants \(R=1\), but the fourth power still acts as \(-1\) in the finite matrices. The square-root automorphy factor accounts for this action on the functions.

## Exact finite character operators

On functions on \(G=\mathbb Z/N\), translations \(U_a f(x)=f(x+a)\) and modulations \(V_b f(x)=e(bx/N)f(x)\) have \(U_a V_b=e(ab/N)V_b U_a\) by direct substitution. Character orthogonality gives the inverse positive-sign transform, \(\mathcal F_N^2=R\) and \(\mathcal F_N^4=I\); changing variables gives \(\mathcal F_N U_a=V_a\mathcal F_N\), \(\mathcal F_N V_b=U_{-b}\mathcal F_N\). This is the finite Heisenberg action. On **odd** \(N\) its quadratic refinement is \(q(x)=s x^2/N\bmod1\), \(2s\equiv1\bmod N\), with polarization \(xy/N\). Multiplication \(T_q=e(q)\) fixes modulations and \(T_q U_a T_q^{-1}=e(-q(a)) V_{-a} U_a\). This differs from using \(x^2/(2N)\) with a representative \(x\) when \(N\) is odd.

For either discriminant module with polarization \(xy/d\), \(d=N\) or \(M^2\), put \(g=d^{-1/2}\sum_x e(q(x))\) and \(F=\mathcal F_d\). Completing a square in the middle of \((F T_q)^2\) gives its kernel \(g d^{-1/2} e(q(z)-q(y+z))\) at \((y,z)\). The third multiplication sums characters and gives \((F T_q)^3=gR\). Also \(|g|=1\) by expanding the squared Gauss sum and translating one index by the other. Thus \(S=g^{-1}F\) satisfies \((ST_q)^3=S^2=g^{-2}R\), \(S^4=g^{-4}I\). For odd prime powers the usual Gauss evaluation gives \(g=(s|p)\varepsilon_p\) at odd \(k\) and 1 at even \(k\), with \(\varepsilon_p=1,i\) for \(p\equiv1,3\bmod4\); split a summation index modulo \(p^{k-1}\) to get \(g_k=g_{k-2}\), and use the classical prime quadratic Gauss sum for \(k=1\). Thus this odd finite module has \(S^4=I\); it is a different quadratic module and central action from the enlarged analytic characteristic module.

If \(U^N=I\) for odd \(N\), then an invertible operator \(P\) with \(PUP^{-1}=-U\) would conjugate \(I\) to \(-I\). In characteristic different from 2 this is impossible on a nonzero space. The even Frobenius orbit parity from Round 114 cannot intertwine faithfully with the odd gear generator as such. Adding a separate even coordinate changes the representation; parity alone supplies no map to the place action. The underlying Fourier, Gauss and theta results are classical (P0), with a P1 gear formulation.
