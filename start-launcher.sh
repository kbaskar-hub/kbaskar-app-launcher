#!/usr/bin/env bash
cd "$(dirname "${BASH_SOURCE[0]}")"
mkdir -p logs
# Already running? Nothing to do.
if ss -ltn "sport = :${DASHBOARD_PORT:-8787}" | grep -q LISTEN; then exit 0; fi
exec node server.js >> logs/launcher.log 2>&1
