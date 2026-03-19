# Review Checklist

Use this checklist when reviewing a port from Ethereum or a generic EVM codebase to Core.

## Compiler and execution model

- Check for `pragma solidity ^1.1.2`.
- Check for any 20-byte address assumptions in externally visible logic.
- Check whether selectors and hash-derived constants were recomputed for Core.

## Cryptography and signatures

- Check whether code still expects `(v, r, s)` instead of a single signature blob.
- Check whether code validates signature length as `171`.
- Check whether code still assumes `ecrecover` returns `address(0)` on failure instead of reverting.
- Check whether signed-message logic still uses the Ethereum prefix instead of the Core prefix.
- Check whether typed-data logic preserves `"\x19\x01" || domainSeparator || structHash`.

## OpenZeppelin and standards

- Check whether `ECDSA` should have become `EDDSA`.
- Check whether `ERC*` naming should have become `CRC*`.
- Check whether file names, contract names, and revert reasons kept Ethereum naming.
- Check whether zero-address validation rejects both `address(0)` and `Checksum.zeroAddress()`.
- Check whether ERC1967 slot constants were replaced with the Core values.
- Check whether interface and admin selectors were replaced with the Core values.

## Tooling and operations

- Check whether examples and scripts still use `forge`, `cast`, `anvil`, `chisel`, or `foundryup` names.
- Check whether RPC calls still use `eth_*` instead of `xcb_*`.
- Check whether network prefix assumptions match the selected network.
- Check whether broadcast flows set energy price explicitly.
