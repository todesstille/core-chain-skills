# Deployment Checklist

Use this checklist before running `spark` or `probe` workflows.

## Build and test

- Run `spark build`.
- Run `spark test`.

## Profile selection

- Pick Devin or mainnet explicitly.
- Confirm every address in the run matches the chosen prefix.
- Query mainnet network id explicitly when mainnet is used.

## Broadcast preflight

- Query energy price with `probe rpc --rpc-url <rpc-url> xcb_energyPrice`.
- Pass an explicit energy price flag on broadcast flows.
- If simulation or startup reports address-prefix issues, pin `--sender` and `--tx-origin`.

## Devin funding

- Generate a Devin-compatible wallet with `probe wallet new --network devin`.
- Claim from `https://api.devin.energy/api/claim`.
- Verify balance with `xcb_getBalance`.
