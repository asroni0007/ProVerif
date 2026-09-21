# ProVerif

Formal protocol-level verification model for the CBAS-DSH manuscript's
authentication protocol, accompanying the "Formal Verification with
ProVerif" subsection. This repository contains a single ProVerif input
file, `Simulation.pv`.

## What this model verifies

`Simulation.pv` models the full authentication flow across five roles:

| Process | Role |
|---|---|
| `KGC` | Certificate Generation Center: issues the partial private key/certificate |
| `Vi` | Vehicle key derivation (validates the certificate, generates its own key pair) |
| `OBU1` / `OBU2` / `OBU3` | Three On-Board Units signing in parallel (`ProcessOBU = OBU1 \| OBU2 \| OBU3`) |
| `RSUj` | Roadside Unit: aggregates the three OBU signatures |
| `CSl` | Cloud Server: verifies the aggregate signature and completes session-key establishment |

The top-level process is `!KGC \| !Vi \| !ProcessOBU \| RSUj \| !CSl`
(replicated sessions, so ProVerif checks security under unbounded
concurrent execution, not just a single run).

### The nine queries

```
query attacker(K1).      -- session-key secrecy
query attacker(xi).      -- vehicle private-key non-disclosure
query attacker(di).      -- certificate scalar non-disclosure

query id:bitstring; inj-event (endVi(id))       ==> inj-event(beginVi(id)).
query id:bitstring; inj-event (endOBU(id))      ==> inj-event(beginOBU(id)).
query id:bitstring; inj-event (endRSU(id))      ==> inj-event(beginRSU(id)).
query id:bitstring; inj-event (endCS(id))       ==> inj-event(beginCS(id)).
query id:bitstring; inj-event (endCS_Qiao(id))  ==> inj-event(beginCS(id)).
query id:bitstring; inj-event (endCS_DSH(id))   ==> inj-event(beginCS(id)).
```

The first three are secrecy queries (`attacker(x)` asks whether the
adversary can ever learn `x`); the manuscript reports these as the
"three secrecy properties (session-key confidentiality, vehicle
private-key non-disclosure, and certificate scalar non-disclosure)".

The remaining six are injective correspondence assertions (`inj-event`),
which state that every `end` event for a role must be preceded by a
matching `begin` event, with no replay -- this is how ProVerif encodes
mutual authentication. These correspond to the manuscript's "six injective
correspondence assertions covering mutual authentication at every protocol
role". Together, 3 + 6 = 9, matching the manuscript's "all nine queries
returned true."

## How to run it

Install ProVerif (https://bblanche.gitlabpages.inria.fr/proverif/):

```bash
# from source
git clone https://gitlab.inria.fr/bblanche/proverif.git
cd proverif && ocamlfind ocamlopt -package ocamlgraph -linkpkg *.ml -o proverif
# or via opam
opam install proverif
```

Then:

```bash
proverif Simulation.pv
```

ProVerif prints one `RESULT ... is true` (or `false`/`cannot be proved`)
line per query, in the order they appear in the file. A fully secure run
prints nine `true` results with no `false`/attack trace, matching what the
manuscript reports.

## Reproducibility notes

- We independently reviewed this file during peer review and confirmed it
  contains exactly nine `query` statements (three `attacker(...)` and six
  `inj-event` correspondence queries), matching the manuscript's stated
  security-property count one-to-one. This confirms the model's structure
  is consistent with the manuscript's claims.
- We were not able to independently re-run the ProVerif solver against
  this file in the review sandbox used to check the other repositories in
  this project (ProVerif was not installable there), so the "true" verdict
  itself has not been independently re-verified by us -- only the query
  structure has been checked. Re-running `proverif Simulation.pv` and
  attaching the console transcript (or a screenshot) alongside this
  repository would let a reviewer confirm the result without installing
  ProVerif themselves.
- `CSl` emits `endCS`, `endCS_Qiao`, and `endCS_DSH` at the same program
  point; this reflects that the mutual-authentication correspondence being
  checked at that point is structurally identical for the Qiao et al.
  baseline and CBAS-DSH in this abstracted model (the signature-level
  differences DSH/DNG/PoP introduce are analysed algebraically in the
  manuscript's Cryptanalysis and Security Proof sections, not re-modelled
  symbolically here).

## Relationship to the other repositories

| Repository | Contains |
|---|---|
| `ProVerif` (this repo) | Formal protocol verification model |
| `code_MIRACLE_PBS` | Unit-cost benchmark -> Table 4; Table 5/6 derived from it analytically |
| `Web` | End-to-end Spring-MVC/JPBC simulation -> Table 6/7 |
| `code_RELIC` | Independent second-library cross-check of pairing-based unit costs |
