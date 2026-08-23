# Mapping Between the Manuscript and ProVerif Artefacts

This document maps the CBAS-DSH construction in the manuscript to the public artefacts. It distinguishes direct symbolic representation from terminating abstractions and prevents results from being attributed beyond the encoded scope.

## Protocol construction

| Paper step | Equations | Paper operation | Submission artefact | Extended artefact | Encoding status |
|---|---:|---|---|---|---|
| Setup | 8 | CA selects `s` and publishes `Ppub = sP` and public parameters | Global `s`, `Ppub`, constructors | Global CA key and public verification key | Symbolic public-key abstraction; the scalar equality is not proved directly |
| KeyGen | 9 | OBU selects `xi` and computes `Xi = xiP` | Local `new xi`; `ECPM(xi,P)` | Target secret `xi`; `pk(xi)` | Extended model uses an ideal public-key constructor to avoid ambiguous dual representations |
| Proof of Possession | 10–12 | OBU proves knowledge of `xi` before certificate issuance | Not represented as an independent cross-role proof in the submission file | Signature-based proof of possession checked by KGC | Authentication abstraction of PoP; not a direct scalar proof of Equations 10–12 |
| CertGen | 13–16 | CA computes `(di,Ri)` and OBU verifies the certificate | `ADD`, `MULT`, `ECPM`, `PA` terms | CA signature binds vehicle key, certificate key, and pseudonym | Certificate-authentication abstraction; concrete scalar equality is outside the convergent model |
| Sign | 17–22 | Deterministic nonce and individual signature | Submission file uses fresh `uOi` | Extended file derives `nonce(tagsig,IDi,payload,xi)` | Extended model represents deterministic nonce derivation; concrete signature scalar is abstracted by ideal signatures |
| Verify | 23 | RSU verifies each individual signature | Symbolic equality using ECC constructors | RSU checks all six vehicle/certificate signature components | Protocol-level authentication abstraction |
| AggSign | 24 | RSU sums individual signature scalars | `ADD(deltaO1,...)` | RSU signs the complete verified three-message batch | Batch-attestation abstraction; does not prove the scalar summation equation |
| AggVerify | 25 | CS verifies the aggregate equation | Symbolic equality using ECC constructors | CS verifies the RSU signature and exact batch binding | Authentication abstraction; concrete aggregate equation and operation count remain algebraic/performance claims |

## ProVerif query mapping

| Query | Paper statement supported | Important boundary |
|---|---|---|
| `not attacker(K1)` in submission model | Figure 9 session-key line | Targets the preserved top-level private name; a process-local derived value shadows this name |
| `not attacker(Ktest)` in extended model | Supplementary session-key confidentiality check | Tests the key-transport abstraction, not the manuscript's original DH-style derivation |
| `not attacker(xi)` | Vehicle private-key non-disclosure | Symbolic non-deducibility under no key-compromise query |
| `not attacker(di)` | Certificate-secret non-disclosure | Submission and extended models differ in how the certificate secret is connected to processes |
| Ordinary agreement | Supplementary authentication evidence | Establishes a matching honest initiation, not one-to-one replay resistance |
| Injective agreement | Strong replay-sensitive correspondence | False at Vi, OBU, and RSU in the extended non-interactive workflow; true for the CS update |
| Reachability | Supplementary non-vacuity evidence | `not event(endX)` reported as `false` means `endX` is reachable |

## Channel mapping

| Model channel | Interpretation |
|---|---|
| `Pub` | Open wireless communication under Dolev–Yao control |
| `Sec` | Protected provisioning/certificate-secret delivery abstraction |

The manuscript sentence stating that the adversary can inject messages on “any channel” is broader than the public model because `Sec` is declared private. The precise artefact-supported statement is that the adversary controls the public wireless channel while protected provisioning is abstracted by `Sec`.

## Replay and freshness

Equations 8–25 and Figure 2 do not define timestamp validation, a freshness window, a verifier challenge, or replay-cache state. Therefore, the extended model does not add such a mechanism. Doing so would be an implementation extension rather than a faithful representation of the submitted protocol.

The valid interpretation is:

- ordinary agreement holds at all four extended roles;
- all completion events are reachable;
- injective agreement holds for the CS update;
- injective agreement is not established for the non-interactive Vi, OBU, and RSU stages because valid transcripts can be replayed.

