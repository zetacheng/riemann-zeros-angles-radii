# Round 124 research decision and review handoff

| Question | Decision | Result |
| --- | --- | --- |
| Gear algebra | C, exact reformulation (P0/P1) | Finite gear tuples model the residue ring with carries and borrows; a differing digit detects the exact valuation at sufficient precision. In the ambient valuation ring the equivalent test uses ideals. |
| Faithful modeling | B locally | A genuine M2 Theta resolution and null-frame family was registered before testing. The symbolic M3 interface is specified, but no computable instance or witness in the automorphic image has been established. |
| Cancellation | B locally, C for a general automorphic bound | The same M2 profile and charges admit a nonzero pairing with cancellation gain 0 or 1, and any specified positive integral gain on changing the allowed integral factor. Thus alternation and the local charged hypotheses do not force strictly positive gain. An actual M3 residue comparison remains unavailable. |
| Sharpness | C at M3 | The M2 noncancellation example attains its term minimum, with no claim of attaining the predicted total exponent. The inverse witnesses operate on different data. |
| Global relevance | C | Neither growth with the actual long order nor a stronger arithmetic budget was established. No global prime-remainder claim. |

For the inert factor comparison, the rigorously available error precision is \(b_*+1/(p-1)\), with \(b_*\) the minimum valuation of the determinant coefficient times the external factorial. For the M2 examples the error vanishes in the homogeneous pairing because the chosen series starts in that degree. Round 123's reviewed local bound remains applicable at all nonsplit primes via `hG`. Nothing here reoptimizes that lower-order loss. [Precision proof](integral-factor-residue-pairing.md) · [Actual scaled and original gauges](long-order-cancellation-sharpness.md)

Suspend the broader cancellation investigation pending a new theorem on the M3 image or its residues. The genuine local examples settle what the Count hypotheses alone can force, while the automorphic question would require additional structure. Consider a v49 integration plan as a separate decision. v48, the reviewed standalone note, T3 and S2 were preserved, and no v49 integration was started.

## Reproduction and review

From the repository root in Lean 4.19.0:

```sh
python3 scripts/round124_prime_gear_vectors.py
python3 scripts/round123_prime_gear.py
python3 scripts/test_audit_lean_axioms.py
(cd lean && lake build) > /tmp/round124-build.log 2>&1
python3 scripts/audit_lean_axioms.py /tmp/round124-build.log
```

The six primes \(3,5,13,17,19,23\) cover M0/M1 arithmetic, finite unramified Frobenius, ramified precision and signed-pairing tests. The M2 code verifies the pre-registered source parameters and evaluates the proved exact degree-two formula at \(p=13\), giving \(d=230999\) and \(q_1=4490640\). The two terminal valuations are \(169/84\) and \(253/84\); nonzero normalized remainders certify them with one and two digits, respectively. The code does not expand the full Theta product and there is no numerical M3 calculation. The Theta reduction, ordinals of negative inputs and finite precision rules are written proofs; the two ideal-level lemmas are Lean-verified. The prior timestamp tests remain in use.

For Claude's review, check the identity resolution and membership of the prescribed \(H\) in the pinned ring, the invertibility of the active restriction of \(Z\) after the independently chosen null-frame matrix, and the exact valuation of both local examples. Check the distinction between the general error-precision bound and the vanishing of that error in the local model. Confirm the all-nonsplit scope correction and the absence of a claimed M3 witness. Leave the PR unmerged pending review and authorization.
