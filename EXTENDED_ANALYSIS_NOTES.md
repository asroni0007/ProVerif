# Extended Analysis Notes

## Purpose

The extended model is a supplementary reproducibility analysis. It preserves the principal protocol roles while adding explicit reachability and separating ordinary from injective agreement.

## Interpretation hierarchy

1. **Secrecy** asks whether the symbolic adversary can derive the queried secret.
2. **Ordinary agreement** asks whether each completed action has a matching honest initiation.
3. **Injective agreement** additionally requires a one-to-one relationship and therefore detects replay of valid transcripts.
4. **Reachability** confirms that the completion events can occur, preventing correspondence results from being accepted vacuously.

## Abstractions

- `Pub` is adversary controlled.
- `Sec` abstracts protected certificate-secret delivery.
- Signatures use ideal constructor/destructor rules.
- The RSU batch attestation is issued only after all individual components verify.
- Session-key establishment is represented as key transport for a terminating secrecy query.

These choices are designed for protocol-level analysis and do not encode the complete scalar algebra of the implementation.

## Reporting guidance

Do not combine ordinary and injective agreement into a single statement. If ordinary agreement is true while injective agreement is false, report that authentication agreement holds but the stronger replay-resistant correspondence is not established for that role.

