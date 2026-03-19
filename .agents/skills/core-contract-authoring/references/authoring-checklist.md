# Authoring Checklist

Use this checklist when writing or updating Core-native contracts.

## Contract shape

- Set `pragma solidity ^1.1.2`.
- Avoid assuming 20-byte externally visible addresses.
- Recompute every selector and hash-derived constant that originally came from Ethereum.

## Signature and auth flows

- Accept signatures as a single `bytes` blob.
- Reject any signature length other than `171`.
- Use `ecrecover(bytes32 hash, bytes signature)`.
- Treat failed recovery as a hard revert path.
- Use the Core signed-message prefix.
- Keep typed-data framing as `"\x19\x01" || domainSeparator || structHash`.

## Integrations and examples

- Use `xcb_*` RPC method names in examples and docs.
- Keep address-prefix expectations explicit when showing external examples.
