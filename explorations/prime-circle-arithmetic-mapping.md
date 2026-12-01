# Prime circles as exact arithmetic tests

## Integer and rational levels

For an integer (a), (Phi_{p,k}(a)=exp(2pi i a/p^k)) is the faithful additive character of (mathbb Z/p^kmathbb Z). Exponent addition proves its character law. Its value is 1 exactly when (a/p^kinmathbb Z), and (Phi_{p,k+1}^p=Phi_{p,k}). For (a
e0), the returning levels are precisely (1,ldots,v_p(a)). In a computation, a return is the exact test (amod p^k=0).

For (A/B
e0), subtract the denominator return count from the numerator count. If (A/B=C/D), then (AD=BC). Counting the initial powers of (p) in products gives (v_p(A)+v_p(D)=v_p(B)+v_p(C)), proving independence of representation. This is a difference of counts, even when both counts are nonzero. There need not be a circle character on the fraction that computes it directly.

## Finite extensions

For a local field (F_v/mathbb Q_p) with ramification index (e_v) and residue degree (f_v), let (G_k=mathcal O_v/mathfrak p_v^k), of order (p^{f_vk}). The dual of a finite abelian group separates points by the cyclic decomposition. If (xin G_k) is nonzero, choose (chi(x)
e1). Multiplication by (chi) permutes the characters, so their sum at (x) equals (chi(x)) times itself and is zero. At zero the sum is (|G_k|). Thus for integral (x),
[
mathbf 1_{mathfrak p_v^k}(x)=|G_k|^{-1}sum_{psiinwidehat G_k}psi(x),
qquad
operatorname{ord}_v(x)=sum_{kge1}mathbf 1_{mathfrak p_v^k}(x)quad(x
e0).
]
For fractional (x), choose (b) with (pi_v^b x) integral, count the returns of (pi_v^b x), then subtract (b). This gives (v_p(x)=operatorname{ord}_v(x)/e_v) in the normalization (v_p(p)=1). Orthogonality uses the complete dual. Detection alone needs a separating subset. At residue degree two the additive group of (mathbb F_9) is ((mathbb Z/3)^2), so any single character has nonzero kernel. Two coordinate characters separate it. Beyond the first layer, ramification also matters to the structure of (G_k).

## Odd layers and the Frobenius question

Counting the multiples of (p^e) between 1 and (n), then interchanging the two finite sums, gives
[
O_p(n)=sum_{e {m odd}}lfloor n/p^efloor
      =sum_{j=1}^nsum_{e {m odd}}mathbf 1_{Phi_{p,e}(j)=1}.
]
The smooth density is (sum_{e {m odd}}p^{-e}=p/(p^2-1)=gamma_p). Equivalently (O_p(n)=v_p(n!)-sum_{jge1}lfloor n/p^{2j}floor). At inert good primes the CM formal group supplies a height-two Frobenius mechanism. The circle filtration above has every layer and permits any externally chosen subset. Cartier duality of torsion group schemes includes their integral group-scheme structure. The ordinary character groups above are duals of finite additive quotients. Residue Frobenius permutes their first-layer characters by pullback. This does not supply a Frobenius lift on the higher additive quotients. For example, (xmapsto x^9) is not additive on (mathbb Z/9), since (2^9equiv8). The circle count gives a structural reformulation and leaves the parity input with the CM formal group. [Round 103 Katz–Chellali derivation](round103-hurwitz-sharpness-audit.md)

For the Gaussian untwisted (H_n), Round 103 gives (v_p(H_n)=gamma_p n-2) for inert (p) and positive (n) divisible by (p^2-1). At (n=p^{2h}-1), the floor residual is (h-2). For the actual (Gamma(n)) normalization subtract (v_p(n)) from the valuation of (H_n). The shift (n-2) in the known congruence, the factorial in the normalization, and the index factor (n) play distinct roles. The new script checks the circle computation against the exact rational recurrence on these sampled progressions through (n=600). [Round 103 arithmetic and period formulas](round103-hurwitz-sharpness-audit.md)
