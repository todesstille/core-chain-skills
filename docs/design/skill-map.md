# Skill Map

This document maps the source material in `docs/source/AGENTS.source.md` to the runtime skill structure.

## Source normalization

- The repository guidance refers to `docs/source/AGENTS.source.md`.
- The checked-in source text was present as `docs/source/AGENTS.md`.
- The content was preserved by copying it to `docs/source/AGENTS.source.md`.
- `docs/source/AGENTS.md` was reduced to a note so the source text no longer acts like runtime instructions.

## Section-to-skill mapping

### `# Project context`

- Mapped to `core-contract-authoring` for chain-specific contract assumptions.
- Mapped to `spart-build-test-deploy` for `spark build` and `spark test`.

### `## 1) Blockchain Parameters (Project-Independent)`

- Mapped to `core-contract-authoring`.
- Split into:
  - `.agents/skills/core-contract-authoring/references/compiler-and-chain.md`
  - `.agents/skills/core-contract-authoring/references/authoring-checklist.md`
- Also reused as review criteria in `review-evm-port-to-core`.

### `## 2) Core OpenZeppelin Compatibility (Project-Independent)`

- Mapped to `core-openzeppelin-usage`.
- Split into:
  - `.agents/skills/core-openzeppelin-usage/references/openzeppelin-compatibility.md`
  - `.agents/skills/core-openzeppelin-usage/references/porting-checklist.md`
- Reused in condensed review form in `review-evm-port-to-core`.

### `## 3) Foxar / Spart Tooling (Project-Independent)`

- Mapped to `spart-build-test-deploy`.
- Split into:
  - `.agents/skills/spart-build-test-deploy/references/tooling-reference.md`
  - `.agents/skills/spart-build-test-deploy/references/deployment-checklist.md`
- Repeated deterministic command flows were promoted into:
  - `.agents/skills/spart-build-test-deploy/scripts/spark-create-with-energy.sh`
  - `.agents/skills/spart-build-test-deploy/scripts/spark-broadcast-script.sh`
- Tooling deltas also feed the review checklist in `review-evm-port-to-core`.

## Why the split looks this way

- `core-contract-authoring` owns contract semantics and chain model assumptions.
- `core-openzeppelin-usage` owns naming, zero-address policy, selectors, and upgradeability compatibility.
- `spart-build-test-deploy` owns command workflows and environment selection.
- `review-evm-port-to-core` owns review-only port auditing across the other three domains.
