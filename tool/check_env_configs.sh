#!/usr/bin/env bash
# Usage: tool/check_env_configs.sh
# Checks config/dev.json, config/staging.json and config/prod.json: valid JSON, ENV equal to the file name,
# an https API_BASE_URL that is not a placeholder (.invalid) for staging and prod, and an ANDROID_PACKAGE.
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."
status=0

fail() {
  echo "config/$1.json: $2" >&2
  status=1
}

for env in dev staging prod; do
  file="config/$env.json"
  if [ ! -f "$file" ]; then
    fail "$env" "file is missing"
    continue
  fi
  if ! jq -e . "$file" >/dev/null 2>&1; then
    fail "$env" "is not valid JSON"
    continue
  fi
  [ "$(jq -r '.ENV // empty' "$file")" = "$env" ] || fail "$env" "ENV must be \"$env\""
  url="$(jq -r '.API_BASE_URL // empty' "$file")"
  case "$url" in
    https://*) ;;
    *) fail "$env" "API_BASE_URL must start with https://" ;;
  esac
  case "$url" in
    *.invalid*) fail "$env" "API_BASE_URL is still a placeholder" ;;
  esac
  [ -n "$(jq -r '.ANDROID_PACKAGE // empty' "$file")" ] || fail "$env" "ANDROID_PACKAGE is missing"
done

[ "$status" -eq 0 ] && echo "Environment configs are valid."
exit "$status"
