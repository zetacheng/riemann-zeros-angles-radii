# Round 123 decision and independent review handoff

**Improvement — A at the actual local Count interface.** Under the original hypotheses and chain rule, the displayed factorial loss \(fN^3(1+\lfloor\log_p B\rfloor)\) can be replaced by \(fN\binom N2(1+\lfloor\log_p B\rfloor)\), using the exact number of variables. The stronger support-sensitive loss is the maximum of \(\sum_i s_p(\alpha_i)/(p-1)-v_p((P_{\rm det})_\alpha)\) over the actual determinant monomials. These are improvements to the finite local error term. The coefficient of the long prime remainder, the leading charged slope and the marked deductions are unchanged. No global improvement has been proved. [Exact statement, hypotheses, proof and source](theta-exponential-carry-valuation.md#stronger-local-inequality-at-the-actual-count-interface)

**Simplification — C.** The serial gear extension makes the odd/even discrepancies and the exact grouped exponential valuations transparent. In the grouped expansion, the outer factorial digit sum cancels the inner multinomial total digit sum. This recovers coefficient integrality (F1) once the actual null-frame divisibility is available. The original coefficient proof already uses Legendre's bound; the new accounting does not replace its formal-group inputs or prove a shorter charged divisibility argument. No direct F2 estimate bypassing coefficient integrality was established.

The principal unresolved question is sharpness for the **same** long-order homogeneous pairing on the actual automorphic image. Theorem C's near-short-order witnesses do not decide it. The exact ambient pairing minimum is available, but occurrence of a minimizing vector in the actual image remains unproved. Treat the gear-based replacement of the theta bridge as suspended. A future continuation would need a concrete result on residue coefficients of the integral factor or a charged pairing witness in the actual image. [Sharpness audit](long-order-carry-sharpness-audit.md)

## Verification

From the repository root in the pinned Lean 4.19.0 environment:

```sh
python3 scripts/round123_prime_gear.py
python3 scripts/test_audit_lean_axioms.py
(cd lean && lake build) >/tmp/round123-build.log 2>&1
python3 scripts/audit_lean_axioms.py /tmp/round123-build.log
python3 scripts/nonmaximal_cm_theta_note.py
latexmk -pdf -outdir=/tmp/round123-note notes/Integral_Theta_Transport_and_Jet_Filtrations.tex
```

The six primes \(3,5,13,17,19,23\) are exact arithmetic tests. The polynomial substitutions and determinant examples are ambient proxies. In particular \(3,5\) are below the pinned minimum nonsplit prime \(13\) in the charged application, and the larger test primes are not asserted to meet the conditions of one shared admissible datum. Lean checks the floor recurrence, capacity count, and exact chart cardinality. The source-level strengthened theorem is a written proof. The independently reviewed timestamp fix is unchanged.

The [standalone note](../notes/Integral_Theta_Transport_and_Jet_Filtrations.pdf) has the verified quotient and degree-and-sum references, explicit finite-extension hypotheses, and a sharp-radius proposition proved from the stated multiplication series and kernel radii. The [LaTeX source](../notes/Integral_Theta_Transport_and_Jet_Filtrations.tex) changes are in a separate editorial commit. This does not reopen isogeny transport.

**Claude handoff.** Check the exact Count scalar (particularly the charge sign and the direction of the determinant inequality), both versions of the digit loss and their scope, the cancellation of \(s_p(m_t)\) in the nested exponential, and the separation between the ambient minimum and the inverse witnesses. Check the note's quotient reference and inverse-logarithm argument. Leave the PR unmerged pending review and authorization. v48, T3 and S2 remain unchanged.
