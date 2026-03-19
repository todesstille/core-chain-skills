#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 5 || $# -gt 7 ]]; then
  echo "usage: $0 <target> <rpc-url> <network-id> <private-key> <energy-price> [sender] [tx-origin]" >&2
  exit 1
fi

target="$1"
rpc_url="$2"
network_id="$3"
private_key="$4"
energy_price="$5"
sender="${6:-}"
tx_origin="${7:-}"

cmd=(
  spark script "$target"
  --rpc-url "$rpc_url"
  --network-id "$network_id"
  --private-key "$private_key"
  --broadcast
  --energy-price "$energy_price"
)

if [[ -n "$sender" ]]; then
  cmd+=(--sender "$sender")
fi

if [[ -n "$tx_origin" ]]; then
  cmd+=(--tx-origin "$tx_origin")
fi

exec "${cmd[@]}"
