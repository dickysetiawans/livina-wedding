#!/bin/sh
set -eu
# Force the intended project/file so the existing invitation deployment is not targeted.
cd "$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"
exec docker compose --env-file .env.small-vps -p livina -f compose.small-vps.yaml "$@"
