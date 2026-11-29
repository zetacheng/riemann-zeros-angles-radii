# Round 67 — Radial Annihilation and Intrinsic Arithmetic Fixed-Point Stability

**Outcome C, with a fixed-point obstruction for ordinary heat.** The author's radial annihilation has an exact realization as disappearance of radial offset, with multiplicity retained and angular separation after a real collision in the de Bruijn–Newman deformation. A taller nearby pair can reverse the motion of an inner pair. The heat deformation moves the original zero divisor and cannot leave it stationary, even up to a zero-free entire factor. The tested Euler-product and Mellin operations therefore do not provide an independent arithmetic fixed point. There is no new bound on the original zeta zeros. The formal baseline remains v23 at 6b5e1f2, with round 66 completed at a889f0d. [v23 manuscript](../paper/Angles_and_Radii_of_the_Riemann_Zeros.tex) · [Round 66](v23-radial-momentum-impulse-ledger.md)

## 1. Reflection, two times and the minimal model

Write $\rho_\pm=\tfrac12\pm\delta+i\gamma$ for a reflected pair, with equal positive multiplicity. The scale orbit $w_\pm(t)=e^{t(\pm\delta+i\gamma)}$ has reciprocal moduli, product $e^{2i\gamma t}$ and common angular velocity $\gamma$. Its opposite radial velocities are constant. The round 66 derivative is with respect to $t=\log b$ and does not move a zero of the underlying function. An independent interaction parameter $\tau$ would move $\rho$ itself. In that case put $P_\pm(\tau)=\Re\rho_\pm(\tau)-1/2$, $D=P_+-P_-$ and $S=P_++P_-$. An impulse along the new trajectory is the increment in $P_\pm$. Reflection forces $S=0$ for a conjugate-reflected pair at each time, without a condition on $D$.

For the proposed equations $\dot P_+=-K(D)$ and $\dot P_-=K(D)$, one obtains $\dot S=0$, $\dot D=-2K(D)$ and
$$
\frac{d}{d\tau}(D^2/2)=-2DK(D).
$$
The linear case $K(u)=\kappa u$ with $\kappa>0$ gives $D(\tau)=D(0)e^{-2\kappa\tau}$ and $I_\pm=\pm D(0)(e^{-2\kappa\tau}-1)/2$ when $S=0$. At any finite time this linear map has an inverse that expands differences. Its infinite-time limit loses the difference. The signed sum is conserved and the square decreases, with no identity transferring this square to an independently defined energy. If $K(0)=0$ and $uK(u)>0$ for $u\ne0$, the only equilibrium on $S=0$ is the origin. For continuous, locally Lipschitz $K$, solutions exist uniquely and extend forward since $|D|$ is bounded by its initial value. A nonzero limiting difference would bound its inward speed away from zero by continuity, a contradiction. Lipschitz uniqueness at zero prevents finite-time arrival from a nonzero initial value. With the non-Lipschitz choice $K(u)=\operatorname{sgn}(u)\sqrt{|u|}$, finite-time arrival is possible. These are model consequences of the imposed sign. The heat flow below produces its own coupling and need not obey this model equation in a multi-root configuration.

## 2. Merge, separate and count zeros

In the centered zeta coordinate $v=s-1/2$, the factor of the two zeros is $(v-i\gamma)^2-\delta^2$. As $\delta\to0$ it converges locally uniformly to $(v-i\gamma)^2$. More generally let a continuous holomorphic deformation $f_\tau$ converge locally uniformly to a nonzero holomorphic function $f_T$, with no zeros of $f_T$ on a small contour enclosing the collision. Rouché gives the same total zero count with multiplicity inside the contour for $\tau$ sufficiently close to $T$. Equivalently the argument-principle integral is integer valued and continuous as long as no boundary zero occurs. Hurwitz excludes the disappearance of an interior limiting zero when the limit is holomorphic and nonzero identically. For a jointly analytic family, Weierstrass preparation isolates the cluster in a monic polynomial factor and a nonvanishing factor. The zero count can change on a fixed domain by exit through its boundary or escape to infinity, or by a zero-pole cancellation in a meromorphic rather than holomorphic family. A projection can delete modes from an observation and does not change the original divisor.

For multiplicity $m$ at each reflected point, the contribution to the logarithmic derivative of $\Xi(v)=\xi(1/2+v)$ from the pair is
$$
\frac{m}{v-i\gamma-\delta}+\frac{m}{v-i\gamma+\delta}
=\frac{2m(v-i\gamma)}{(v-i\gamma)^2-\delta^2}.
$$
The coalescent residue is $2m$. The other pair at $-i\gamma$ follows by the even and real symmetries of $\Xi$. In a Hadamard product an exponential normalization contributes a holomorphic term to the logarithmic derivative and cannot change these residues. The explicit formula retains multiplicities in the zero-side test sum. Opposite signed radial coordinates do not cancel the poles.

The elementary heat example is exact. For $f_0(z)=(z-a)^2+b_0^2$,
$$
e^{-\tau\partial_z^2}f_0(z)=(z-a)^2+b_0^2-2\tau.
$$
The two nonreal roots meet at $\tau=b_0^2/2$, giving one double root at $a$, and then split along the real axis. In the heat coordinate $s=1/2+iz/2$, a root $z=x+iy$ has $P=-y/2$ and angle parameter $\gamma=x/2$. Thus the two roots before the collision have radial difference $\sqrt{b_0^2-2\tau}$ in absolute value. Their signed impulses are opposite. After collision their unit-circle angle difference, before wraparound, is $t\sqrt{2\tau-b_0^2}$. The apparent change from radial separation to angular separation is the sign change of the same quadratic discriminant. The polynomial flow is invertible on polynomials of fixed degree, even though the labelled root paths are singular at collision. This realizes routes A and B in a deformed family. Route C cannot occur at an interior collision of this kind.

## 3. The de Bruijn–Newman family and the full zero equation

Use
$$
\Phi(u)=\sum_{n\ge1}(2\pi^2n^4e^{9u}-3\pi n^2e^{5u})e^{-\pi n^2e^{4u}},
\qquad H_\tau(z)=\int_0^\infty e^{\tau u^2}\Phi(u)\cos(zu)\,du .
$$
For $\xi(s)=\tfrac12 s(s-1)\pi^{-s/2}\Gamma(s/2)\zeta(s)$ the normalization is $H_0(z)=\xi(1/2+iz/2)/8$. To check it, split the usual theta Mellin integral at $1$, and put $a(u)=e^u\sum_{n\ge1}e^{-\pi n^2 e^{4u}}$. At $s=1/2+iz/2$ the split gives $\xi(s)=1/2-(1+z^2)\int_0^\infty a(u)\cos(zu)\,du$. Theta inversion gives $a(-u)=a(u)+\sinh u$, hence $a'(0)=-1/2$. Also $(a''-a)/8=\Phi$. Two integrations by parts give the constant $1/2$ and the stated normalization. With the alternative $s=1/2-iz/2$ all identities follow from evenness, and only the designation of the upper half-plane is reversed. The heat parameter $\tau$ is independent of $t=\log b$.

The series is positive for $u\ge0$ and its tail decays faster than $e^{-c e^{4u}}$ for a suitable $c>0$. On compact complex sets of $z,\tau$ this controls each differentiated integrand by an integrable majorant. Thus $H$ is jointly entire, and $\partial_\tau H=-\partial_z^2H$. For real $\tau$ it is even and real on the real axis, and $H_\tau(0)>0$. Splitting the integral at a constant times $\log(2+|z|)$ bounds $\log^+\!\max_{|z|\le R}|H_\tau(z)|=O_\tau((R+1)\log(R+2))$, using super-exponential decay beyond the split. In particular the order is at most one. Jensen gives a zero count $O_\tau(R\log(2+R))$ and $\sum_{\lambda}|\,\lambda\,|^{-2}<\infty$ for the nonzero zeros, counted with multiplicity. Hadamard factorization and evenness therefore give the normalized product in opposite-root pairs,
$$
H_\tau(z)=H_\tau(0)\prod_{\{\lambda,-\lambda\}}(1-z^2/\lambda^2),
$$
with repeated pairs included. The paired tails and their logarithmic derivatives converge normally away from zeros since each paired derivative term is $O_z(|\lambda|^{-2})$.

A simple root follows an analytic local branch and
$$
\dot z_j=\frac{H_\tau''(z_j)}{H_\tau'(z_j)}
=2\lim_{R\to\infty}\sum_{|\lambda|\le R,\;\lambda\ne z_j}\frac1{z_j-\lambda}.
$$
Remove the simple factor $z-z_j$ and differentiate the logarithm of the residual factor at $z_j$ to obtain this formula. The opposite root $-z_j$ itself stays in the sum. The limit uses entire symmetric pairs in the tail; an unordered sum of absolute values of the complex kernel is unjustified. If the other zeros lie in a fixed horizontal strip, the imaginary component of a single far-root term is $O(|\lambda|^{-2})$, so that component converges absolutely for each fixed simple root. These statements apply on intervals where the tracked zero remains simple. Other zeros may be repeated and enter its equation with multiplicity. At a multiple tracked zero, use a local polynomial factor instead of dividing by $H_\tau'$. This is the same dynamics as Polymath's Proposition 3.1 and the earlier motion calculation of Csordas–Smith–Varga. Rodgers–Tao's Theorem 11 gives the principal-value equation on the real simple regime used in their proof.

De Bruijn's strip theorem for $H_\tau$ says that if the zeros at $\tau_0$ are in $|\Im z|\le B$, then for $\tau>\tau_0$ they are in $|\Im z|\le\sqrt{\max(B^2-2(\tau-\tau_0),0)}$. Starting at zero time, the critical strip for zeta gives $B=1$. The global theorem handles an unattained strip supremum and behavior at infinity. The classical Newman threshold satisfies “all zeros real exactly for $\tau\ge\Lambda$.” Consequently RH is $\Lambda\le0$. The unconditional Rodgers–Tao lower bound $\Lambda\ge0$ makes RH equivalent to $\Lambda=0$. The upper bound for a positive deformation time and the reality of its zeros say nothing by themselves about $\Lambda\le0$. The published Polymath upper bound $0.22$ is an example of a positive-time result. No external RH proof is used as an input here. [de Bruijn 1950, Theorem 13](https://pure.tue.nl/ws/portalfiles/portal/1769368/597490.pdf) · [Newman 1976](https://www.jstor.org/stable/2041319) · [Csordas–Smith–Varga 1994](https://www.math.kent.edu/~varga/pub/paper_206.pdf) · [Rodgers–Tao, Theorem 11](https://arxiv.org/abs/1801.05914) · [Polymath, Proposition 3.1 and Theorem 3.2](https://arxiv.org/abs/1904.12438)

## 4. What the neighbours do

For a simple branch $z_+=a+ib$ with conjugate $z_-=a-ib$ and $b>0$, write $R_+$ for the rest of the sum. Then
$$
\dot b=-1/b+\Im R_+,\qquad (b^2)'=-2+2b\Im R_+.
$$
A real root at $c$ contributes $-2b/((a-c)^2+b^2)$ to $\dot b$. A separate conjugate pair $c\pm id$, with $d>0$ and horizontal difference $D=a-c$, contributes exactly
$$
-\frac{4b(D^2+b^2-d^2)}{[D^2+(b-d)^2][D^2+(b+d)^2]} .
$$
All denominators are positive for distinct roots. A pair helps contraction if $d^2<D^2+b^2$, has zero combined vertical contribution at equality, and can slow or reverse contraction if $d^2>D^2+b^2$. Multiplicity scales its contribution. A horizontal separation at least the common strip half-width $B$ makes every such pair inward, including arbitrarily high-index roots far from the tracked horizontal coordinate. The possible outward contribution is localized to the horizontal range $|D|<\sqrt{d^2-b^2}$. This recovers the sign inequality used in Polymath's proof of Proposition 3.3. For the topmost upper root every other individual contribution has nonpositive imaginary part. The partner supplies $-1/b$, so $(b^2)'\le-2$ there. In a finite simple configuration the maximum of finitely many smooth squared altitudes has this upper one-sided derivative at each positive maximum. For a polynomial with distinct initial roots the heat discriminant is a nonzero polynomial in $\tau$, so only finitely many exceptional times occur. Continuity across them gives the same finite strip bound. The infinite analytic theorem is the one cited in §3.

If a pair satisfies $b\Im R_+\le1-\eta$ for a fixed $\eta>0$ while it remains nonreal and simple, integrating gives $b^2(\tau)\le b^2(\tau_0)-2\eta(\tau-\tau_0)$. This bounds the survival time by $b^2(\tau_0)/(2\eta)$ **provided** the branch can be continued to that time without a different collision or leaving the window on which the estimate holds. There is an unconditional local regime near an isolated real double zero at time $T$. On a fixed neighbourhood factor $H_\tau$ as a monic quadratic with the two tracked roots times a jointly analytic zero-free factor $g_\tau$. For real $\tau$, the quotient has real symmetry and $g_\tau'/g_\tau$ is real on the real axis. Along a vertical segment in a smaller neighbourhood,
$$
|\Im R_+|=2|\Im(g_\tau'/g_\tau)(a+ib)|\le 2M b,\qquad
M=\sup| (g_\tau'/g_\tau)' |.
$$
Thus $(b^2)'=-2+O(b^2)$ for the conjugate side of the isolated collision, with $2b\Im R_+\le4M b^2$. The isolation and analytic neighbourhood yield the finite constant $M$. This local estimate does not give the isolation of an arbitrary pair.

The actual continuation through a double real zero follows without solving the singular root ODE. Put $u=z-a$, $\sigma=\tau-T$ and prepare $H_{T+\sigma}(a+u)=(u^2+A(\sigma)u+B(\sigma))g(\sigma,u)$, with $A(0)=B(0)=0$. Evaluating the heat equation at $(0,0)$ gives $B'(0)=-2$ since $g(0,0)\ne0$. The discriminant is $8\sigma+O(\sigma^2)$ and $A,B$ are real for real $\sigma$. Hence just before collision $b^2=2(T-\tau)+O((T-\tau)^2)$, and afterwards the two real roots have separation $2\sqrt{2(\tau-T)}(1+O(\tau-T))$. At an isolated order-$m$ zero the scaled leading polynomial is $e^{-\partial_u^2}u^m$ for positive time and $e^{+\partial_u^2}u^m$ for negative time, scaling by $\sqrt{|\tau-T|}$. Indeed the heat equation gives the degree-$m$ terms in parabolic degree $k+2j=m$ by $\partial_\tau^j=(-1)^j\partial_z^{2j}$. The remainder is $O(|\tau-T|^{(m+1)/2})$ on compact sets of the scaled coordinate. Hermite roots are real and simple for the positive-time polynomial and rotated by $i$ on the negative side, and Rouché gives one root near each scaled simple root. If the collision centre is real, conjugation makes each separated positive-time root real. For a collision off the real axis the translation to that off-axis centre remains. This is a local expansion at an already-existing collision, consistent with Polymath's Hermite description.

The real and vertical effects use the same deterministic analytic kernel. On a simple finite real configuration the dynamics is the gradient ascent of $2\sum_{i<j}\log|x_i-x_j|$. Its real repulsion is not a claim that every adjacent real gap increases under all neighbours. For complex coordinates the Euclidean gradient of $\log|z|$ has vector $z/|z|^2$, whereas the analytic force $1/z=\bar z/|z|^2$ reverses the vertical component. The corresponding finite complex log derivative $U=P'/P$ satisfies $U_\tau=-U_{zz}-2UU_z$ off the poles. Connections to deterministic logarithmic-gas, Burgers or Calogero-type dynamics do not add stochastic Dyson noise, and GUE statistics do not yield a sign for an individual zeta zero. The pair force is antisymmetric, so $\sum_j z_j$ is constant in a finite system, while $(\sum_j z_j^2)'=2n(n-1)$ for $n$ roots by pairwise summation. Thus the continued roots retain degree and the centroid, and their second moments change by a forced amount. In particular a monic polynomial of degree at least two has no stationary complete divisor under this heat flow, even when every root is real. Forward invariance of the real-rooted locus is weaker than stationarity. There is no equality interpreting that change as the arithmetic impulse of round 66.

## 5. Exact counterexamples and reproducible finite tests

Take $P_0(z)=(z^2+1)(z^2+4)$ with roots $\pm i,\pm2i$. The inner upper root has velocity in the vertical direction $-1+2-2/3=1/3>0$. The full polynomial is
$$
P_\tau(z)=z^4+(5-12\tau)z^2+4-10\tau+12\tau^2.
$$
The discriminant as a quadratic in $z^2$ is $9-80\tau+96\tau^2$. At $(10-\sqrt{46})/24$ the two upper roots collide off the real axis, and their lower conjugates do the same. Between this time and $(10+\sqrt{46})/24$ the values of $z^2$ are nonreal conjugates. At the second time the collisions are on the real axis, and for greater time there are four real roots. The constant term is strictly positive at all real times, so no root at zero is missed by this discriminant description. This explicit finite example has the even and real symmetries of $H_\tau$ and refutes universal inward motion of each pair. By contrast the example $z(z^2+1)$ heats to $z(z^2+1-6\tau)$, so the central real neighbour speeds up the collision to $\tau=1/6$, with order three at collision and three real roots afterwards.

The companion script runs deterministic finite models with one, two or three displaced pairs, real neighbours, and two horizontal spacings seeded from the first four repository zeta heights. The heights are used solely for abscissae. The displaced roots are all toy inputs. The script applies the terminating heat series to the polynomial and computes numerical roots at specified times. It also reports the initial comparison with the softened kernel $2\bar d/(|d|^2+1/4)$, which has no claim to a heat evolution.

| Finite configuration | Initial $\dot b$ for first upper root | Softened initial $\dot b$ | Heat collision or separation check |
| --- | ---: | ---: | --- |
| $\pm i$ | $-1$ | $-0.941176$ | Exact double root at $1/2$ |
| $\pm i,0$ | $-3$ | $-2.541176$ | Exact triple root at $1/6$ |
| $\pm i,\pm2i$ | $1/3$ | $0.010175$ | Exact two collision times above |
| $\pm i,\pm2i,\pm3i$ | $0.833333$ | $0.459044$ | Six real roots at sampled time $1$ |
| Height-seeded toy, original relative spacing | $-2.510785$ | $-1.808526$ | Six real roots by the sample at $0.345$ |
| Height-seeded toy, spacing multiplied by $0.15$ | $-2.847062$ | $-2.134812$ | Six real roots by the sample at $0.345$ |

Run the script with Python and NumPy. It prints the radial difference and other-root velocity initially, and the signed and absolute radial sums, radial square, sorted radial-rate changes, angular spread and numerical multiplicity count at snapshots. It uses the reflected sign convention $P=-\Im z/2$. For the analytic quadratic example the branch impulses and angular separation are exact in §2. For the multi-root snapshots the data specify the multiset, and do not assign individual impulses across collisions, where branch labels cease to be unique. The script does not certify root reality near a numerical tolerance or certify the first collision time in the higher-degree and height-seeded cases. [Reproducible script](../scripts/radial_annihilation.py)

## 6. What a global Lyapunov function can and cannot show

For simple finite heat roots $z_j=x_j+iy_j$ the unweighted vertical sum satisfies
$$
\frac{d}{d\tau}\sum_j y_j^2
=-4\sum_{j<k}\frac{(y_j-y_k)^2}{|z_j-z_k|^2}.
$$
Antisymmetrization of the pair contributions proves this identity. It is strictly negative when some conjugate pair is nonreal, since that pair contributes $-4$. Thus a finite heat configuration with nonreal roots cannot be an equilibrium even when some inner pairs initially expand. This is a global inequality in the auxiliary heat time. It has no arithmetic fixed-point conclusion. Its extension by continuity across finitely many collisions holds for the value of the sum, although the simple-root formula itself stops at collision.

For the fixed zeta divisor both proposed weighted functionals are finite with, for example, $W(\gamma)=e^{-\gamma^2}$, by the strip bound and $N(T)=O(T\log(2+T))$. Strict positivity of $W$ means either functional vanishes precisely when every radius equals one. In heat coordinates a weight depends on $x_j/2$ and the radial variable is $-y_j/2$. Omitting the harmless scale factors and writing weights on $x$ directly, the finite analogue differentiates to
$$
\sum_j W'(x_j)\dot x_j y_j^2
-4\sum_{j<k}
\frac{(W(x_j)y_j-W(x_k)y_k)(y_j-y_k)}{|z_j-z_k|^2}.
$$
There is no general sign for this weighted expression. In the quartic counterexample move the taller pair horizontally by a sufficiently small nonzero distance to preserve the strict initial upward velocity of the inner pair by continuity. Choose a positive smooth weight constant and large near the inner abscissa and constant and small near the outer abscissa. The derivative of the weighted sum is then positive at zero time by choosing the ratio sufficiently large. There is no movement-of-weight term initially because both derivatives $W'$ vanish there. For a specific fixed weight and an infinite flow, differentiating such sums also requires tail domination and control around collisions. Bounded vertical strip and a zero count give convergence of the weighted values, not a uniform bound on inverse gaps needed for a termwise derivative. The first-absolute-moment variant also keeps the weight transport term and requires treating crossings at zero. No strict arithmetic dissipation has been derived.

## 7. Tests for an intrinsic arithmetic fixed point

**Heat does not fix the original divisor.** If at some real $\tau\ne0$ the complete zero divisor of $H_\tau$ agreed with that of $H_0$, the even order-one products in §3 would give $H_\tau=cH_0$ with a nonzero constant. Injectivity of the Fourier transform on the even integrable kernels gives $(e^{\tau u^2}-c)\Phi(u)=0$ almost everywhere. Positivity of $\Phi$ on the half-line makes that impossible. This excludes a fixed divisor for ordinary heat even with a zero-free factor, without assuming where the original zeros lie. On the real line a root of $H_\tau$ may stay real under heat and still move horizontally. Positivity of the original theta-derived kernel and evenness do not make it a heat equilibrium.

**The Euler-product analogue fails in two ways.** In the region of convergence the formal operator $\exp((\tau/4)\partial_s^2)$ on the uncompleted Dirichlet series assigns coefficients $e^{\tau(\log n)^2/4}$. For $\tau>0$ the terms fail to tend to zero at every fixed $s$. For $\tau<0$ the series is entire by absolute convergence on each compact set, but its coefficients are not multiplicative, since the quotient of the $mn$ weight by the two separate weights is $e^{(\tau/2)\log m\log n}$. In particular coprime prime factors already violate the condition for an ordinary Euler product. The failure of multiplicativity is checked in Lean. On the completed function the actual heat generator in $s$ is $\tfrac14\partial_s^2$ applied *after* multiplication by $M(s)=\tfrac12s(s-1)\pi^{-s/2}\Gamma(s/2)$. Dividing the infinitesimal variation by the same $M$ gives
$$
\frac14\left[\zeta''+2(M'/M)\zeta'+(M''/M)\zeta\right].
$$
Along real $s\to+\infty$, Stirling and its logarithmic derivatives give $M'/M=\tfrac12\log(s/(2\pi))+O(1/s)$ and $M''/M=(M'/M)^2+O(1/s)$. The first two zeta derivative terms tend to zero even with the log factor, while $\zeta\to1$. The infinitesimal grows like $(\log s)^2/16$. Every Dirichlet series absolutely convergent in a right half-plane tends to its first coefficient along that ray by domination. This excludes a differentiable realization of the completed heat generator in an absolutely convergent Dirichlet-series algebra with the original completion factor. It does not exclude changing completion factors or a different arithmetic evolution.

**Other tested operations.** Keeping prime and prime-power logarithmic derivatives exactly, together with the completion, fixes the function up to a constant by uniqueness in the right half-plane and analytic continuation. This supplies a fixed point with zero velocities, with no independently derived strict sign. Normalized Mellin scale or convolution acts by a scalar multiplier in the Mellin domain. On a domain where the multiplier is analytic and never zero, it preserves every zero and its multiplicity with no interaction. A multiplier introducing zeros or poles needs separate divisor control and cannot simply remove off-line modes. The round 63 theta quotient acts on a preexisting divisor and scales its amplitudes, and the round 64 fixed-space norm costs give no radial interaction. The local CM kernel and Frobenius maps have independently defined arithmetic meaning, but neither gives a map of the zeta divisor with a differential inequality. The explicit formula with fixed prime and archimedean terms is a fixed zero readout, not a deformation. Heat changes its kernel and its test responses. The product formula and round 66 determinant-one counterexample balance signed local log amplitudes of an arithmetic object. The heat identity here balances pair velocities on zeros. No map equating or controlling these quantities on the same arithmetic object has been found. [Round 63](v22-circle-arithmetic-dynamics.md) · [Round 64](v22-e8-spectral-norm-transfer.md) · [Round 65](v22-chebyshev-circle-height-engine.md) · [Round 66](v23-radial-momentum-impulse-ledger.md)

A conditional fixed-point theorem is immediate once its separate inputs hold. Suppose an independently defined arithmetic evolution fixes the full zeta divisor in a faithful representation and proves for each possible off-line reflected pair that $D'=-K(D)$ with $D K(D)>0$ for $D\ne0$. The unchanged divisor gives $D'=0$. Strictness implies $D=0$ and reflection then gives both radial components zero. The same reasoning works with a strict Lyapunov inequality under justified convergence. The independent sign proof on that arithmetic fixed point is precisely the missing step. Ordinary heat supplies motion with the required signs only in specified regimes, and fails the fixed-point premise. Exact prime invariance of the tested operations supplies no strict force. There is neither an independent zero-free exponent nor contraction of the original zero circle from this route.

## 8. Candidate manuscript section — Radial Annihilation and the Stability of the Critical Circle

Zeta proposed that reflected inner and outer zeros might interact so that their opposite radial offsets disappear, leaving the critical circle as a stable configuration. Reflection pairs the offsets and fixes their signed sum. A nonzero difference remains possible under that symmetry. The circle's scale parameter only multiplies that difference in log radius. A separate interaction time is needed before an impulse records any change in the zero positions.

The de Bruijn–Newman flow is an exact setting for such motion. A simple conjugate pair contributes an inward vertical velocity to itself, whereas the same complex kernel contributes horizontal repulsion to real pairs. An isolated double real collision preserves two zeros with multiplicity, and the pair reappears on the real axis as the time increases. In the original circle coordinates this is loss of radial offset and subsequent angular separation. The four-root example shows that neighbours can at first impede the motion, and an off-axis collision can preserve an off-axis configuration. Zero counts on a fixed contour prohibit deletion in an ordinary holomorphic collision.

The original arithmetic function has its zero divisor at zero heat time. Ordinary heat changes that divisor, and positive-time strip contraction does not place the transition at or before zero. A fixed-point proof would require independent arithmetic operations with a faithful divisor, a proof of stationarity for $\xi$, and a strict vertical inequality on that same representation. The closed arithmetic ledger offers an exact signed balance but does not establish such an inequality, or a transfer of radial separation into a local index. These are separate proof obligations. Neither the finite-model example nor statistical repulsion supplies them.

## 9. Verification and attribution

Lean verifies antisymmetric coupling, the conditional reflected equilibrium, the imaginary kernel and conjugate-pair sign formula, the inward topmost contribution, the quartic counterterm, the antisymmetrized two-root energy identity, the quadratic polynomial heat formula, and failure of multiplicativity of the heat weights. The analytic normalization, collision and divisor arguments and the conditional absolute-convergence obstruction are written proofs. The finite root snapshots are numerical. The v23 manuscript is unchanged.

Zeta proposed the inner–outer interaction, radial annihilation and arithmetic fixed-point criterion. ChatGPT/Selene developed the exact motion comparison, finite counterexample and arithmetic fixed-point obstructions for this round. Codex carried out the formalization, reproducible finite tests and repository verification. Claude's previous manuscript section and Ledger interpretation provide the recorded context. No new independent Claude review was performed here. The original heat, zero-motion, strip and transition results are credited to the individual external sources cited in §§3–4. [Contribution record](../CONTRIBUTIONS_LOG.md)
