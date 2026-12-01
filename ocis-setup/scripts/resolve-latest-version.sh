#!/usr/bin/env bash
set -euo pipefail

# Prints the latest owncloud/ocis release version (without the leading "v") to stdout.
AUTH_HEADER=()
[[ -n "${GITHUB_TOKEN:-}" ]] && AUTH_HEADER=(-H "Authorization: Bearer ${GITHUB_TOKEN}")
curl -sf "${AUTH_HEADER[@]}" https://api.github.com/repos/owncloud/ocis/releases/latest \
  | jq -r '.tag_name | ltrimstr("v")'
