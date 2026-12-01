# Normal jets and arithmetic Sharpness

## What the diagonal proves

Let \(z_c\) be six copies of the variables of a theta product \(\Theta\). At the pinned local embedding the ordinary Taylor coefficients can have negative valuation. The first integrality result uses a different parameter, the translated Weierstrass series \(Y\). The ring in question consists of integral series after substituting \(Y(\mu_i z)\) for formal variables.

The norm-pair congruence makes \(\exp(\delta^2g(z)-g(\delta z))\) integral in \(Y\), where \(\theta=\exp(-g)\). Multiplying these identities and using \(\sum_c\delta_c^2=0\) gives a diagonal integral product. It has constant term 1, so its inverse also lies in the translated-parameter ring. After the prescribed formal scaling both are ordinary integral series in \(z\). This supplies the unit needed later in Sharpness. [Detailed upstream reconstruction](upstream-diagonal-integrality.md)

## What a normal derivative sees

Keep a displacement \(y\) in the zeroth argument, setting the six arguments to \(x+y,\delta_1x,\ldots,\delta_5x\). Setting \(y=0\) recovers the diagonal. In contrast the ambient normal coordinate \(w_c=z_c-\delta_c z_0\) vanishes on the diagonal and maps to \(-\delta_c y\) after displacement. This illustrates why equal diagonal products cannot determine the normal coefficients of arbitrary ambient series. The two-block substitution only sees one vector of displacement directions. [Diagonal ideal and filtrations](rees-algebra-valuation-filtration.md)

Suppose \(q=p^e\), and a term of the integral coupling exponent is \(z_\sigma^q z_\tau\). Its first normal derivative in the source direction has a factor \(q\). The partner derivative is \(x_\sigma^q\) with coefficient 1. That coefficient remains visible after reduction. For a self-partner the two directions coincide and give the unit \(q+1\). The partner index in the actual application uses \(-p^e\), thereby retaining CM conjugation.

Repeating the partner derivatives at the selected places and multiplicities yields an integral series times \(c_\varpi^{J_0}\), with \(c_\varpi=\varpi^{p+1}/p\). The selected family condition makes the residues of the partner derivatives have strict lowest terms after restriction to the chosen source variables. Their product and the diagonal unit preserve the indicated residue. If the selected coefficient is \([x^{\nu'}y^{\nu''}]G\), its valuation after multiplying by \(\nu''!\) is \(J_0 v_p(c_\varpi)\). Dropping \(\nu''!\) or undoing the scale without a correction changes this valuation. [Normal-jet calculation](normal-jet-frobenius-couplings.md)

## How a genuine indicator is found

The two-block coefficient first gives an existence bound over independent allocations in six variables per place. The residual degree is realized using another six copies and a tight-frame unit direction. NearPairs and factorial corrections control the resulting loss. Realizing the allowed integral factors and expanding over finite residue indicators then yields some exponent and some indicator with the required bound. One multiplier is fixed before the prime is considered. The chosen exponent and residue class may vary with the local gauge. The individual initial term in two blocks need not remain the identical coefficient after these existence steps. [Twelve-copy extension and quantifiers](upstream-diagonal-integrality.md)

## Why this does not give a Schur comparison

On the forward side a Schur jet tests a matrix-shaped series by products of differential minors. The actual first diagram uses height-\(k\) columns with \(k>1\). Pad twelve inverse variables into rows of just one matrix column and adjust to the place degree using one spare row. The selected coefficient survives this operation exactly. Yet the differential minors all vanish on this one-column subspace, as \(ZY\) has rank at most one there. The weighted coefficient pairing with the padded series is therefore zero, so every Schur entry is zero as well. This gives an exact obstruction to recovering the inverse coefficient through that formal padding. The separate question on the actual restricted lifting lattice needs a transport of marked data with additional column directions. [Forward comparison audit](forward-jet-indicator-comparison.md)
