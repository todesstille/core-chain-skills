# Core Chain Skills

This repository is a reusable Codex skills repository for smart-contract work on a Core-like blockchain stack.

The source material is preserved in `docs/source/AGENTS.source.md`. The runtime repository behavior is intentionally split into focused skills under `.agents/skills/` instead of keeping one large instruction file.

## Skills

### `core-contract-authoring`

Use this skill when writing or editing contract code that must follow Core compiler, hashing, signature, address, and RPC rules.

### `core-openzeppelin-usage`

Use this skill when adapting OpenZeppelin-based contracts, upgradeable patterns, selectors, slot constants, token-standard names, or zero-address handling.

### `spart-build-test-deploy`

Use this skill when building, testing, simulating, funding Devin accounts, or deploying with `spark` and `probe`.

### `review-evm-port-to-core`

Use this skill when reviewing a port from Ethereum or a generic EVM codebase to this Core-like environment.

## How To Use These Skills In Codex

Place the repository where Codex can read it as a skills source, then invoke a skill by name in the prompt when the task matches its scope.

Use explicit invocation when you want deterministic routing. Example prompts:

- `Use the core-contract-authoring skill to write a permit-style verifier for this Core-like chain.`
- `Use the core-openzeppelin-usage skill to adapt this ERC721Upgradeable contract to Core naming and selectors.`
- `Use the spart-build-test-deploy skill to build, test, and prepare a Devin deployment command.`
- `Use the review-evm-port-to-core skill to review this Ethereum-to-Core migration.`

## How To Test The Skills

Test each skill with an explicit invocation that matches exactly one job.

### Contract authoring

Prompt:

```text
Use the core-contract-authoring skill to update this contract so its signature recovery follows Core rules.
```

Expected behavior:

- The response should apply `pragma solidity ^1.1.2`.
- The response should treat `ecrecover` and signature length as Core-specific.
- The response should avoid drifting into deployment instructions.

### OpenZeppelin usage

Prompt:

```text
Use the core-openzeppelin-usage skill to convert this ERC1967-based upgradeable token contract to Core naming and constants.
```

Expected behavior:

- The response should use `CRC*` naming where applicable.
- The response should use the Core selector and slot constants.
- The response should avoid turning into a generic contract-authoring guide.

### Spart build and deploy

Prompt:

```text
Use the spart-build-test-deploy skill to prepare the exact spark commands for Devin, including explicit energy price.
```

Expected behavior:

- The response should use `spark` and `probe`.
- The response should require explicit profile data and energy price.
- The response should mention the provided wrapper scripts when appropriate.

### Port review

Prompt:

```text
Use the review-evm-port-to-core skill to review this migrated codebase for leftover Ethereum assumptions.
```

Expected behavior:

- The response should produce review findings against Core deltas.
- The response should check compiler, signature, selector, naming, RPC, and tooling assumptions.
- The response should stay in review mode instead of rewriting the whole project.
