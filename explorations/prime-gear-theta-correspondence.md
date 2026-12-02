# Prime Circle modulation and gear characters

The original circles are \(C_p(n)=e(n/p)-1\) for primes. Use the phase \(1+C_p(n)\), where \(e(z)=e^{2\pi iz}\). For \(N=p^k\), \(e(an/N)\) is a phase of the first \(k\) serial gear digits. Indeed if \(n\equiv\sum_{j<k}d_jp^j\pmod N\), then
\[
 e(an/p^k)=\prod_{j<k}e(ad_j/p^{k-j}).
\]
For \(k=1\) this is the original phase raised to \(a\). The higher phases belong to the gear extension. They detect torsion characters through the cyclic residue group, without changing the prime indexing of the original circles.

For any real \(v\), Fourier transformation of \(f_t(x)e(vx)\) translates \(\widehat f_t\) by \(v\). Poisson summation gives the exact correspondence
\[
 \Theta_{p,k}(t,a)=\sum_n e^{-\pi tn^2}e(an/p^k)
   =t^{-1/2}\sum_m e^{-\pi(m-a/p^k)^2/t}.
\]
This includes the requested prime-circle formula. A fixed phase offset corresponds to a fixed displacement on the dual real lattice, with the sign determined by the Fourier convention. It does not identify this displacement with the Frobenius partner on the pinned place orbit.

Let \(G_k=\mathbb Z/p^k\mathbb Z\). Adding a gear refines a residue with \(p\) possible new digits; forgetting that digit is the reduction \(G_{k+1}\to G_k\). The dual maps inject characters by inflation \(a\mapsto pa\bmod p^{k+1}\). Equivalently the frequency remains \(a/p^k=pa/p^{k+1}\), and so \(\Theta_{p,k+1}(t,pa)=\Theta_{p,k}(t,a)\). The integer multiplication-by-\(p\) operation shifts the digit vector, with a low zero and truncation at high precision. Its character pullback is \(a\mapsto pa\) within a fixed level. The injection \(G_k\to G_{k+1}\) by \(x\mapsto px\) is another map; its character restriction is \(a\bmod p^{k+1}\mapsto a\bmod p^k\). For sums over fibres, \(\sum_{x\equiv r\bmod p^k}e(ax/p^{k+1})\) is zero unless \(p\mid a\), and is \(p e((a/p)r/p^k)\) otherwise, by the geometric sum.

The inverse limit of the \(G_k\) is \(\mathbb Z_p\); its continuous circle characters have open kernel (a sufficiently small arc contains no nontrivial subgroup), so the dual is the direct limit of the finite duals, identified with \(\mathbb Q_p/\mathbb Z_p\) via the finite fractions \(a/p^k\). Compatibility under inflation keeps the same character, whereas arbitrary sequences of increasingly high-order characters give no limiting series. These are classical duality identities (P0), with the Prime Gear presentation P1. [Characteristics and finite representation](prime-gear-weil-representation.md)
