# Reproducing the pinned Lean dependency graph

Alpöge pin 5b395ffb49b628e2f373f664a8160f4fbfb7e88c has upstream Lean **4.37.0-rc1**, Mathlib 31ce06eaadf4a200c0e1407c5f10953cf606b8f8, and TauCeti 2a9233e5be32675476ae438bef6f6dd4ba93eb64. Use that upstream toolchain for this graph. The separate repository verification libraries use Lean 4.19.0. Roots are New.star_inequality, New.grh, riemannHypothesis and LFunction_eq_zero_re, loaded by importing Main at the private olean level. [Pinned upstream](https://github.com/leanprover-community/riemann-hypothesis/tree/5b395ffb49b628e2f373f664a8160f4fbfb7e88c) · [Extraction run](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/46645584139)

## Workflow

1. Check out the exact upstream pin with the manifest intact and select its lean-toolchain. In the upstream directory run the prescribed lake exe cache get and then lake build --no-build, or perform the full upstream build from source. Run the extractor outside that project's tracked src directory. Cached oleans are sufficient for this inventory; this does not certify how the cached proof was built.
2. In the upstream directory run the following commands, with RESEARCH_REPO set to the absolute checkout of this repository.

    lake env lean --run "$RESEARCH_REPO/scripts/extract_upstream_dependencies.lean" /tmp/round111-dependencies.jsonl
    lake env lean --run "$RESEARCH_REPO/scripts/extract_upstream_dependencies.lean" /tmp/round111-dependencies-again.jsonl
    cmp /tmp/round111-dependencies.jsonl /tmp/round111-dependencies-again.jsonl
    python3 "$RESEARCH_REPO/scripts/analyze_dependency_graph.py" /tmp/round111-dependencies.jsonl "$RESEARCH_REPO/explorations/dependency-graph"

3. Compare the generated JSON and DOT hashes or use git diff on the result. The GitHub workflow runs both traversals against validated pinned artifacts, compares the exports byte-for-byte, and publishes the artifacts. The local Cloud cache endpoints returned HTTP 403; the actual extraction with the exact Lean and pinned caches was performed by GitHub Actions.

## Algorithm and limits

For each reached name, inspect its ConstantInfo and traverse the type using Lean's expression constant walker; walk theorem bodies as proof edges, and definition/opaque values as definition edges. The private import level and allowOpaque=true make imported theorem bodies available. Constructor and recursor links and constants in recursor reduction rules are recorded separately as kernel edges. A visited-name set prevents repeated expansion and makes the walk finite in the presence of metadata cycles. Unresolved references fail the export; the Python stage also checks proof bodies at all roots and all required anchor names. The raw artifact preserves every typed edge observed under this rule. It uses compact node and module IDs, with an explicit field order.

For each anchor group, reverse breadth-first search assigns a group bit to every node from which an anchor is reachable (including at length zero). The classified file records one shortest next hop per group for each reachable node, so the complete representative paths can be reconstructed. Alternative paths can be recovered from the raw adjacency, and selected counterfactual paths are materialized in the interface JSON. A raw first-contact point has more than one group and no immediate child of the same mask. Cycles and different notions of projection may give different first contacts. The semantic DOT and supporting-path JSON retain only the manually selected mathematical interfaces. They suppress ordinary coercions, typeclasses, imported infrastructure, most numeric proof steps and same-role intermediate definitions for readability. The raw artifact applies none of these semantic exclusions.

This is a reachable declaration graph of elaborated types, values and recorded kernel metadata. It excludes unused imports, tactic source traces and alternative proofs of the same proposition. An edge identifies occurrence, not indispensability. Removing nodes in a reachability query simulates pruning existing proof trails and is not a proof of a replacement theorem. No temporary axiom is part of either Lean deliverable. [Semantic interface audit](prime-volume-interface-audit.md)

## Observed counts and transport

The two upstream traversals each reached **234,021 declarations**. There are **10,365,645 directed declaration pairs**, with **5,065,362 type**, **8,842,354 proof**, **838,824 definition**, and **14,031 kernel** edges when the labels are counted separately. A pair can have several labels. Anchor reachability gives 56 P-only, 31,862 V-only, 4,741 P–V and 32 P–V–S. The empty class has 197,330 nodes. The other masks have count zero in this closure. In particular, the zero S-only count has no implication that prime arithmetic can replace structural inputs; the selected anchor sets share downstream infrastructure and short-order constants.

The first byte-for-byte checked extraction built the original 106.72 MB raw JSON and uploaded it. GitHub rejected that one file for regular Git transport. The repository format therefore stores each ordered typed adjacency array as cumulative-sum deltas starting from zero. Decoding with an integer prefix sum restores every original target ID and edge label. The node rows and module IDs are unchanged. The Graphviz artifact is the source-checked semantic subset rather than a rendering of ten million edges.

- [Raw graph](dependency-graph/raw-dependencies.json)
- [Full per-node classification and next hops](dependency-graph/classified-dependencies.json)
- [Reviewed interface paths and cut queries](dependency-graph/interface-candidates.json)
- [Semantic DOT](dependency-graph/theorem-dependencies.dot)

The compact, lossless transport workflow succeeded, and its post-processing verified byte-for-byte equality of classification, interface and DOT files against the original artifact. The raw compact file is about 73 MiB. Decoding recovers the original raw JSON SHA-256 2939eac89b493e27a02503372c7b187f76c26defc2013a694a130390498f811c. [Transport verification](https://github.com/zetacheng/riemann-zeros-angles-radii/actions/runs/46647030069)
