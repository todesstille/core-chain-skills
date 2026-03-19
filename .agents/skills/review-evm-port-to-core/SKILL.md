---
name: review-evm-port-to-core
description: Use this skill when reviewing, auditing, or sanity-checking a smart-contract port from Ethereum or generic EVM assumptions to the Core-like chain, especially for missed compatibility changes across compiler behavior, hashing, signatures, addresses, OpenZeppelin naming, selectors, slots, RPC usage, and spart workflows. Do not use it as the primary skill for writing new contracts, for performing OpenZeppelin-only adaptations, or for executing build and deployment commands.
---

# Review EVM Port To Core

Use this skill for review-only work on an EVM-to-Core migration.

## Do

- Review the port against the checklist in [review-checklist.md](references/review-checklist.md).
- Flag Ethereum assumptions that survive the port unchanged.
- Verify canonical terminology and constants against [canonical-deltas.md](references/canonical-deltas.md).
- Prefer findings with exact file and line references.

## Do Not

- Do not use this skill as the main implementation guide for new code. Use `core-contract-authoring`.
- Do not use this skill as the main compatibility guide for one isolated OZ adaptation. Use `core-openzeppelin-usage`.
- Do not use this skill for CLI execution details. Use `spart-build-test-deploy`.

## References

- Read [review-checklist.md](references/review-checklist.md) for the structured audit pass.
- Read [canonical-deltas.md](references/canonical-deltas.md) when checking whether a port preserved Ethereum-only assumptions.
