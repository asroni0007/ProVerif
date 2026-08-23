# Proposed Minor-Revision Clarification

This note provides narrowly scoped wording that aligns the manuscript with the reproducible artefacts without changing the CBAS-DSH construction or its algebraic security claims.

## Formal-verification paragraph

Recommended replacement:

> The submitted ProVerif artefact contains three secrecy queries and six injective-correspondence queries, whose reported outcomes are reproduced under ProVerif 2.05. As a supplementary reproducibility analysis, we additionally separate ordinary from injective agreement and explicitly test reachability of all completion events. The extended symbolic model confirms the three secrecy properties under its documented abstractions, ordinary agreement at the Vi, OBU, RSU, and CS roles, and reachability of all four completion events. The stronger injective analysis identifies replay acceptance at the non-interactive Vi, OBU, and RSU stages, while the CS credential-update correspondence remains injective. These results delimit the protocol-level authentication claim: matching honest participation is established, whereas one-to-one replay resistance at the non-interactive stages requires an explicit freshness mechanism not specified in Equations 8–25.

## Threat-model sentence

Replace:

> the adversary can observe, replay, and inject messages on any channel simultaneously

with:

> the adversary can observe, replay, modify, and inject messages on the public wireless channel, while protected certificate provisioning is abstracted through a private channel.

## Replay claim

Replace:

> ruling out replay at any role

with:

> establishing ordinary authentication agreement at all modelled roles; the supplementary injective analysis separately identifies replay limitations at non-interactive stages.

## Qiao/DSH comparison claim

Replace:

> enabling a direct side-by-side comparison

with:

> providing parallel CS-side correspondence labels within the common submission-model abstraction.

The performance and cryptanalytic comparisons with Qiao et al. remain supported by their separate algebraic and experimental analyses; the ProVerif event labels should not be described as two independent concrete protocol implementations.

## Conclusion claim

Replace:

> Dynamic anonymity, unforgeability, and unlinkability are all covered in the protocol-level ProVerif model.

with:

> The ProVerif artefact addresses symbolic secrecy and authentication correspondence. Dynamic anonymity and unlinkability require observational-equivalence models and are outside the present ProVerif query set, while unforgeability is addressed by the separate EUF-CMA reductions and algebraic analysis.

## Revision classification

These are claim-scope and reproducibility clarifications. They do not change Equations 6–25, the DSH/DNG construction, the EUF-CMA reductions, the aggregate-verification operation count, or the implementation benchmarks. They are therefore suitable for a minor revision provided the editor does not require a new anti-replay protocol mechanism.

