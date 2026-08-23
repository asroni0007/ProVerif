# CBAS-DSH ProVerif Verification Artefacts

This repository provides the formal-verification artefacts accompanying the manuscript:

> **Security and Performance of Certificate-Based Aggregate Signature Scheme for VANET through Domain-Separated Hashing and Deterministic Nonce Generation**

## Repository organisation

| Location | Description |
|---|---|
| `Simulation.pv` | Original repository file corresponding to the submitted manuscript. |
| `submission-artifact/Simulation_original.pv` | Archival copy of the nine-query submission model used for Figure 9. |
| `submission-artifact/results_original_reported.txt` | Text transcription of the Figure 9 verification summary. |
| `extended-analysis/Simulation_extended.pv` | Supplementary post-submission model with additional agreement and reachability checks. |

The original submission artefact remains unchanged and is preserved for exact traceability. The extended analysis is supplementary: it does not replace the model or figure included in the submitted manuscript.

## Submission verification summary

The model associated with Figure 9 contains nine queries:

- three secrecy queries for `K1`, `xi`, and `di`;
- six injective-correspondence queries for the Vi, OBU, RSU, CS, Qiao-labelled CS, and DSH-labelled CS events.

ProVerif reports all nine submission queries as `true` under the symbolic assumptions encoded in that file.

### Why the submission queries are reported as true

The result must be interpreted within the submitted model's exact abstraction boundary:

1. `xi`, `di`, and `K1` are declared as private names. The Dolev–Yao adversary has no destructor that extracts them from the one-way symbolic constructors used in the model; therefore, ProVerif does not derive these queried names.
2. The private channel `Sec` abstracts protected system provisioning and certificate-related exchanges. Active interception and injection are modelled on `Pub`, while `Sec` is outside adversarial control.
3. Authentication is encoded through begin/end correspondence events. Under the event placement and process conditions of the submission file, ProVerif finds no trace that violates the nine stated correspondences.
4. The Qiao-labelled and DSH-labelled CS queries in the submission model are parallel labels evaluated at the same CS acceptance point. They report the same correspondence outcome within that common CS-side abstraction; they should not be read as two independent concrete implementations.

These results support the nine properties exactly as expressed in the submission model. As with any symbolic verification, they apply only to the encoded constructors, channels, events, and equations. A successful correspondence result alone does not demonstrate event reachability unless reachability is checked separately.

## Supplementary extended analysis

To strengthen reproducibility and make reachability explicit, `extended-analysis/Simulation_extended.pv` adds:

- four ordinary-agreement queries;
- four independent reachability queries;
- cross-role event placement;
- aligned honest message flows;
- explicit verification of the three-message batch before RSU attestation;
- a session-key test value connected to the transported session key.

The extended file contains 15 queries in total:

| Query group | Count |
|---|---:|
| Secrecy | 3 |
| Injective agreement | 4 |
| Ordinary agreement | 4 |
| Reachability | 4 |

This supplementary analysis distinguishes basic authentication agreement from the stronger one-to-one property required to exclude replay. A `false` injective result identifies acceptance of a replayed valid transcript under the current non-interactive abstraction; it is not a program failure and does not negate a separately proved ordinary-agreement result.

## Run the extended analysis

Requirement: ProVerif 2.05.

```bash
chmod +x run_extended_verification.sh
./run_extended_verification.sh
```

The script checks syntax, records the ProVerif banner, runs all queries, and saves the complete output to:

```text
extended-analysis/results_extended.txt
```

Manual command:

```bash
proverif extended-analysis/Simulation_extended.pv \
  | tee extended-analysis/results_extended.txt
```

## Reachability interpretation

For a source query written as:

```text
query x:bitstring; event(endX(x)).
```

ProVerif may display:

```text
RESULT not event(endX(x)) is false.
```

This means that ProVerif found an execution reaching `endX`; therefore, `false` is the required reachability outcome.

## Verification scope

The extended file is a terminating symbolic protocol model. Concrete ECC scalar equations and the concrete aggregate-signature equation are represented through convergent signature and batch-attestation abstractions. Session-key establishment is represented by key transport for the secrecy test.

The artefacts therefore support protocol-level symbolic secrecy and authentication claims under their documented assumptions. They do not independently establish concrete ECC implementation security, computational unforgeability, anonymity, unlinkability, revocation, or forward secrecy.

The exact mapping from Equations 8–25 to the model generations is provided in [`MODEL_MAPPING.md`](MODEL_MAPPING.md). Reviewer-facing wording suitable for a scope clarification or minor revision is provided in [`MINOR_REVISION_NOTE.md`](MINOR_REVISION_NOTE.md).

## Reproducibility statement

Results should always be attributed to the exact model and commit that generated them. Complete ProVerif output should be retained without manual reconstruction, and ordinary agreement, injective agreement, and reachability should be reported separately.
