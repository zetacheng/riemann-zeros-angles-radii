# Precision at the point of use

Let \(G\) be the valuation lower bound required on a specific entry or output in its original target gauge. Suppose an error coefficient in a scaled series has valuation at least \(N\), the monomial involved has scaling weight \(w(\alpha)=\sum r_i\alpha_i\), and an identified subsequent scalar has valuation \(-t\). For the ordinary monomial derivative \(\alpha!\) the error lower bound is
\[
N-w(\alpha)+v_p(\alpha!)-t.
\]
It suffices that this be at least \(G\). Use \(N-w(\alpha)-t\) when the derivative valuation has already canceled against the Taylor normalization. A polynomial test requires the same check on the relevant summands or a justified stronger cancellation. Degree and chosen directions affect recovery, and an unknown map can also introduce a smaller effective precision.

In the pin, `dvd_subst_coupling_directionSubst_of_charges` demands a divisibility by \(\pi\) for specific nonexempt couplings and uses exact linear substitutions to obtain it. At the entry level in `IsMarked.ω_ofSplitPlaces_mem_raises`, the valuation demand is \(\mathrm{divisibilityBound}-\mathrm{fillingCharge}\) before counting the neighbor and scaling terms. The late full-mark gauge demands \(\mathrm{gain}-2\ell_p\) for the original composed output. Its proof already uses transfer exponents, low columns, the cancellation of the scaling pieces and the reserve estimate. If errors enter a compatible chain, the bound in [composition](approximate-transport-composition.md) would use the actual gauge of each intervening arrow. No candidate endpoint map identifies its error with these tested entries, so neither one common \(N\) nor an actual loss term \(t\) is established for the proposed transport.

There is a sharper **conditional** route at the exact `Count` interface. In `norm_jet_minorProd_le_of_isChargeExponent`, put \(B=\texttt{boxes}\), \(m_{\rm fill}=\texttt{fillingCharge}\), and \(G_{\rm dir}=F(\varpi\,\mathrm{directionSubst})\) in the notation of the proof. The exact chain-rule norm uses the scalar magnitude
\[
\|\varpi\|^B p^{-m_{\rm fill}}\prod_{\tau,h}\|\det g_{\tau,h}\|^{\kappa_{\tau,h}}.
\]
If a candidate identifies the output via that same chain rule, an error integral in every degree-\(B\) coefficient of the actual \(G_{\rm dir}\) suffices at the Legendre step, which only needs degree-\(B\) coefficient integrality. If one instead measures the error after replacing the original coupling pairings, the relevant error must preserve divisibility by \(\pi\), uniformly for the actual nonexempt pairs with \(e\le\log_p B\). These are different locations in the proof with different precision requirements. Neither observation establishes absolute error recovery for a rescaled theta series or eliminates the determinant factor.

Legendre's exact formula is \(v_p(\alpha!)=\sum_i\sum_{j\ge1}\lfloor\alpha_i/p^j\rfloor\). In the original theta evaluation the pairings undo the reciprocal multi-factorial, and elsewhere Legendre terms are part of the pinned argument. Switching an ordinary jet basis to \(T^k/k!\) multiplies off-diagonals by \(i!/j!\) and preserves its leading factors. Factoring out a diagonal coordinate scaling commutes with this basis change. This supplies no fresh factorial credit inside the charged comparison. [Loss allocations](actual-arithmetic-loss-allocation.md)
