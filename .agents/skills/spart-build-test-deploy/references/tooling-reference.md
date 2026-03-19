# Tooling Reference

## Tool mapping

- `forge` -> `spark`
- `cast` -> `probe`
- `anvil` -> `shuttle`
- `chisel` -> `pilot`
- `foundryup` -> `foxarup`

## Foxar source of truth

- Repo: `https://github.com/bchainhub/foxar`
- Nonce-fix sequence to check first:
  - `cba86ce` (`fix: nonce on simulation`)
  - `d980b35` (`fix: deploy nonce`)
  - `4f6db45` (`fix: nonce`)

## Network profiles

Do not rely on implicit defaults. Select a profile and pass explicit flags or env.

### Devin

- address prefix: `ab...`
- rpc: `https://xcbapi.corecoin.cc/`
- network id: `3`

### Mainnet

- address prefix: `cb...`
- rpc: mainnet RPC endpoint for your environment
- network id: query via `probe network-id --rpc-url <mainnet-rpc>`

## Address prefix validation

- All addresses in one run must match the selected network prefix.
- Devin runs use `ab...`.
- Mainnet runs use `cb...`.
- Treat prefix mismatch as a configuration error first.

## Devin faucet flow

- Generate a Devin-compatible keypair: `probe wallet new --network devin`
- Faucet endpoint: `POST https://api.devin.energy/api/claim`
- Request encoding: multipart form
- Field: `address`
- The faucet address must be Devin-prefixed and must not include `0x`.
- Verify funds with `probe rpc --rpc-url https://xcbapi.corecoin.cc/ xcb_getBalance ab<address> latest`

## Canonical spark flows

- Build: `spark build`
- Test: `spark test`
- Create deployment:
  - `spark create src/<YourContract>.sol:<YourContract> --rpc-url <rpc> --network-id <id> --private-key "$PK"`
- Script, read-only:
  - `spark script script/<Script>.s.sol:<Script> --rpc-url <rpc> --network-id <id>`
- Script, broadcast:
  - `spark script script/<Script>.s.sol:<Script> --rpc-url <rpc> --network-id <id> --private-key "$PK" --broadcast`
- If startup or simulation shows address-prefix errors, pin origin:
  - `--sender "0x$ADDRESS" --tx-origin "0x$ADDRESS"`

## Energy price policy

- For broadcast deploy and script flows, set energy price explicitly.
- Preflight check:
  - `probe rpc --rpc-url <rpc-url> xcb_energyPrice`
- Use explicit flag:
  - `--energy-price <value>`
- Some commands may use:
  - `--with-energy-price <value>`
