---
name: spart-build-test-deploy
description: Use this skill when building, testing, simulating, or deploying contracts with the Core-like Foxar or spart toolchain, including spark, probe, shuttle, pilot, network-profile selection, faucet flow, and explicit energy price handling. Do not use it for contract semantics or OpenZeppelin compatibility work by itself, and do not use it for review-only EVM port audits.
---

# Spart Build Test Deploy

Use this skill for deterministic command-line workflows around the Core toolchain.

## Do

- Follow the command mapping and network-profile rules from [tooling-reference.md](references/tooling-reference.md).
- Prefer explicit profile inputs over implicit defaults.
- Validate address prefixes before treating failures as contract bugs.
- Set energy price explicitly for broadcast deploy and script flows.
- Use the scripts in `scripts/` when they match the requested workflow.

## Do Not

- Do not use this skill to decide contract semantics or cryptographic behavior. Use `core-contract-authoring`.
- Do not use this skill to decide OpenZeppelin naming or slot compatibility. Use `core-openzeppelin-usage`.
- Do not use this skill as a migration review rubric. Use `review-evm-port-to-core`.

## References

- Read [tooling-reference.md](references/tooling-reference.md) for the canonical tool mapping, profiles, faucet flow, and command templates.
- Read [deployment-checklist.md](references/deployment-checklist.md) before executing a build, test, or broadcast flow.

## Scripts

- Use [spark-create-with-energy.sh](scripts/spark-create-with-energy.sh) for `spark create` with explicit energy price and optional pinned sender or origin.
- Use [spark-broadcast-script.sh](scripts/spark-broadcast-script.sh) for `spark script --broadcast` with the same explicit flags.
