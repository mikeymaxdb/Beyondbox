#!/usr/bin/env bash
# Validate and install the Caddyfile, then reload Caddy. Run as root on the server.
set -euo pipefail

readonly SRC="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/Caddyfile"
readonly DEST=/etc/caddy/Caddyfile

caddy validate --config "$SRC" --adapter caddyfile
install -m 0644 "$SRC" "$DEST"

systemctl enable caddy
systemctl reload-or-restart caddy
