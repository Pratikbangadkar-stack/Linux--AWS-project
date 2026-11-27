#!/usr/bin/env bash
set -euo pipefail
root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cat > "$tmp/curl" <<'MOCK'
#!/usr/bin/env bash
printf '%s' "${MOCK_HTTP_CODE:-200}"
exit "${MOCK_CURL_EXIT:-0}"
MOCK
chmod +x "$tmp/curl"
export PATH="$tmp:$PATH"
check() {
    local expected_rc=$1 expected_text=$2 code=$3 curl_rc=$4 result rc=0
    result=$(MOCK_HTTP_CODE="$code" MOCK_CURL_EXIT="$curl_rc" bash "$root/scripts/healthcheck.sh") || rc=$?
    [[ "$rc" == "$expected_rc" && "$result" == *" $expected_text "* ]] || {
        printf 'FAIL rc=%s output=%s\n' "$rc" "$result" >&2
        exit 1
    }
    printf 'PASS: HTTP %s, curl exit %s -> %s\n' "$code" "$curl_rc" "$expected_text"
}
check 0 HEALTHY 200 0
check 1 UNHEALTHY 503 0
check 1 UNHEALTHY 000 7
check 1 UNHEALTHY 000 28
