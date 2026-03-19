# Compiler And Chain Reference

## Compiler and execution model

- Pragmas should always be `pragma solidity ^1.1.2`.
- Addresses are 22 bytes.
- `keccak256` is implemented as SHA3-256 under the hood.
- All function selectors and hash-derived constants differ from Ethereum and must be recomputed for Core.

## Cryptography differences vs Ethereum

- `ecrecover` takes two arguments: `ecrecover(bytes32 hash, bytes signature)`.
- Failed recovery hard reverts and burns `63/64` gas.
- Signature length is fixed to `171` bytes; reject any other length.
- No exposed `(v, r, s)` tuple exists at Solidity level.
- The signed-message prefix is `"\x19Core Signed Message:\n32"`.
- Typed-data hashing keeps EIP-712 framing: `keccak256("\x19\x01" || domainSeparator || structHash)`.

## Address derivation model

- A 32-byte `secp256k1` private key derives a raw 20-byte EVM-style address.
- Core addresses are 22-byte ICAN addresses: network prefix + BCD checksum + raw address.
- Network prefixes used by `Checksum.toIcan`:
  - mainnet: `0xcb`
  - devin: `0xab`

## RPC model

- Core RPC uses `xcb_*` methods, not `eth_*`.
- Example method: `xcb_getBalance`.
