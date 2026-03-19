---
name: core-contract-authoring
description: Use this skill when writing or editing smart contracts for the Core-like chain in this repository, especially when contract logic must respect Core compiler, address, hashing, signature, or RPC differences. Do not use it for OpenZeppelin naming and compatibility migration by itself, for spart build or deployment command execution by itself, or for review-only requests that are primarily about porting an EVM codebase to Core.
---

# Core Contract Authoring

Use this skill for authoring contract code that must be correct for the Core execution model.

## Do

- Apply the canonical pragma and execution assumptions from [compiler-and-chain.md](references/compiler-and-chain.md).
- Recompute selectors and hash-derived constants for Core instead of assuming Ethereum values.
- Treat signature handling as Core-specific before writing auth or permit logic.
- Use the Core signed-message prefix and typed-data framing from the reference.
- Use the Core RPC naming from the reference when examples need RPC calls.

## Do Not

- Do not rename OpenZeppelin APIs here. Use `core-openzeppelin-usage` for that job.
- Do not turn this skill into a deployment checklist. Use `spart-build-test-deploy` for that.
- Do not perform a review-only pass here. Use `review-evm-port-to-core` when the task is auditing a port.

## References

- Read [compiler-and-chain.md](references/compiler-and-chain.md) for canonical compiler, address, hashing, signature, and RPC facts.
- Read [authoring-checklist.md](references/authoring-checklist.md) when drafting or revising contract code.
