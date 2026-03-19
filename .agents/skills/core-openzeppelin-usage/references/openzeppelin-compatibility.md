# Core OpenZeppelin Compatibility

## Naming and library compatibility

- OpenZeppelin `ECDSA` corresponds to `EDDSA` in this ecosystem.
- ERC standards are named `CRC*`:
  - `CRC20` / `CRC20Upgradeable`
  - `CRC721` / `CRC721Upgradeable`
  - `CRC1155` / `CRC1155Upgradeable`
- Use Core naming in file names, contract names, and revert reasons.

## Core OpenZeppelin repositories

- Non-upgradeable: `https://github.com/bchainhub/openzeppelin-contracts`
- Upgradeable: `https://github.com/bchainhub/openzeppelin-contracts-upgradeable`

## Zero-address policy

- Two zero-like values exist: `address(0)` and `Checksum.zeroAddress()`.
- For mint or burn style events with no real transfer, emit the real zero value: `address(0)`.
- Any non-zero address validation must reject both `address(0)` and `Checksum.zeroAddress()`.

## ERC1967 slot constants

- implementation: `0x169aa7877a62aec264f92a4c78812101abc42f65cbb20781a5cb4084c2d639d7`
- admin: `0x5846d050da0e75d43b6055ae3cd6c2c65e1941ccb45afff84b891ff0c7a8e50e`
- beacon: `0x79d0e26f0ed6a26bf96d37944c615e11aedbfafe56e064339e13dad9525cda31`
- rollback: `0x9918ff29762f88fdc924c0a0ba5589b288a6baef366b4981f9a6f4309baada55`

## Common selector differences

- `admin()` selector: `0xeb8325fb`
- `implementation()` selector: `0xf5d97006`
- ERC1271 `isValidSignature(bytes32,bytes)` selector: `0x95f9a59b`
- ERC165 `supportsInterface(bytes4)` selector: `0x80ada41b`
