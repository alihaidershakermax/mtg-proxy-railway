#!/bin/sh
set -eu
if [ -z "${SECRET:-}" ]; then echo "SECRET environment variable is required" >&2; exit 1; fi
PORT="${BIND_PORT:-3128}"
printf 'secret = "%s"\nbind-to = "0.0.0.0:%s"\nprefer-ip = "prefer-ipv4"\nallow-fallback-on-unknown-dc = true\n\n[defense.blocklist]\nenabled = false\n' "$SECRET" "$PORT" > /tmp/config.toml
exec /mtg run /tmp/config.toml
