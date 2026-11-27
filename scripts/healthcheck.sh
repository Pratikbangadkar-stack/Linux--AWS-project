#!/usr/bin/env bash
set -euo pipefail
url="${HEALTH_URL:-http://127.0.0.1/}"
now=$(date -u '+%Y-%m-%dT%H:%M:%SZ')
if code=$(curl --silent --show-error --max-time 5 --output /dev/null --write-out '%{http_code}' "$url") && [[ "$code" == 200 ]]; then
    printf '%s HEALTHY status=%s\n' "$now" "$code"
else
    printf '%s UNHEALTHY status=%s\n' "$now" "${code:-000}"
    exit 1
fi
