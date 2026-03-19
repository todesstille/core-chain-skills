# Canonical Deltas

These are the canonical deltas to verify during a port review.

## Chain model

- `pragma solidity ^1.1.2`
- 22-byte addresses
- `keccak256` implemented as SHA3-256
- Core selectors and hash-derived constants differ from Ethereum

## Signature model

- `ecrecover(bytes32 hash, bytes signature)`
- fixed signature length `171`
- failed recovery hard reverts
- prefix `"\x19Core Signed Message:\n32"`
- typed-data framing `keccak256("\x19\x01" || domainSeparator || structHash)`

## OpenZeppelin model

- `ECDSA` -> `EDDSA`
- `ERC*` -> `CRC*`
- reject both `address(0)` and `Checksum.zeroAddress()` for non-zero validation
- use `address(0)` for mint and burn style events with no real transfer

## Tooling model

- `forge` -> `spark`
- `cast` -> `probe`
- `anvil` -> `shuttle`
- `chisel` -> `pilot`
- `foundryup` -> `foxarup`
- `eth_*` RPC methods become `xcb_*`
