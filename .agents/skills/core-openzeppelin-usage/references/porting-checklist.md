# OpenZeppelin Porting Checklist

Use this checklist when adapting OpenZeppelin-based code.

## Naming

- Rename `ECDSA` usage to `EDDSA` where the ecosystem expects it.
- Rename ERC-family contract usage to the matching `CRC*` form.
- Keep the Core naming in source file names, contract names, and revert reasons.

## Validation and events

- Reject both `address(0)` and `Checksum.zeroAddress()` for non-zero address checks.
- Use `address(0)` for mint and burn style events with no real transfer.

## Upgradeability and interface details

- Replace ERC1967 slot constants with the Core values from the compatibility reference.
- Replace selector assumptions with the Core values from the compatibility reference.
