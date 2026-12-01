#!/usr/bin/env bash
set -euo pipefail

# Rewrites the https://<host>:9200 placeholder in $1 to $OCIS_URL, writing to $2.
# Shared by the Keycloak realm patch and the web UI config patch.
SRC="$1"
DST="$2"

OCIS_URL_SED_SAFE=$(printf '%s' "$OCIS_URL" | sed -e 's/[\&|]/\\&/g')
sed -e "s|https://[^/\"]*:9200|${OCIS_URL_SED_SAFE}|g" "$SRC" > "$DST"
