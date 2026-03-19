---
name: core-openzeppelin-usage
description: Use this skill when adapting OpenZeppelin-based contracts, upgradeable patterns, token standards, zero-address checks, or selector and slot constants to the Core-like ecosystem. Do not use it for general contract authoring that does not touch these compatibility surfaces, for spart command workflows, or for a broad review of an EVM-to-Core port.
---

# Core OpenZeppelin Usage

Use this skill when code depends on OpenZeppelin conventions or Ethereum-standard names that change on Core.

## Do

- Apply the canonical naming and compatibility rules from [openzeppelin-compatibility.md](references/openzeppelin-compatibility.md).
- Preserve Core naming in file names, contract names, and revert reasons.
- Use the zero-address policy from the reference instead of Ethereum defaults.
- Use the Core ERC1967 slot constants and selector values from the reference.

## Do Not

- Do not use this skill as the primary guide for compiler or RPC behavior. Use `core-contract-authoring`.
- Do not use this skill for `spark` or `probe` workflows. Use `spart-build-test-deploy`.
- Do not use this skill alone for a full migration audit. Use `review-evm-port-to-core`.

## References

- Read [openzeppelin-compatibility.md](references/openzeppelin-compatibility.md) for canonical names, repos, zero-address policy, slots, and selectors.
- Read [porting-checklist.md](references/porting-checklist.md) when converting Ethereum-style OZ usage to Core naming and behavior.
