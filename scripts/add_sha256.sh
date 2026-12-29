#!/usr/bin/env bash
# Adds (or refreshes) the :sha256 digest in the `spec.source` line of each podspec.
#
# Usage: scripts/add_sha256.sh <VERSION> <ROOT_URL>
#   e.g. scripts/add_sha256.sh 26.8.4 https://rbsc.repositories.cloud.sap/nexus3/repository/<repo-id>/ios
#
# - Downloads every xcframework zip first and computes its SHA256 (needs ~/.netrc credentials).
# - Only if ALL downloads succeed are the podspecs patched, so a failure never leaves a
#   half-updated set of podspecs behind.
# - Idempotent: an existing :sha256 in `spec.source` is replaced, never duplicated.
set -euo pipefail

if [ $# -ne 2 ] || [ -z "$1" ] || [ -z "$2" ]; then
  echo "Usage: $0 <VERSION> <ROOT_URL>" >&2
  exit 2
fi

VERSION="$1"
ROOT_URL="${2%/}"
PODS="SAPCommon SAPFoundation SAPFiori SAPFioriFlows SAPML SAPOData SAPOfflineOData"

cd "$(dirname "$0")/.."

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

# Phase 1: check podspecs, download zips, compute digests.
for pod in $PODS; do
  spec="$pod/$VERSION/$pod.podspec"
  if [ ! -f "$spec" ]; then
    echo "error: $spec not found" >&2
    exit 1
  fi
  if ! grep -q 'spec\.source[[:space:]]*=.*:http =>' "$spec"; then
    echo "error: no 'spec.source = { :http => ... }' line in $spec" >&2
    exit 1
  fi

  url="$ROOT_URL/$pod/$VERSION/$pod-$VERSION-Release.xcframework.zip"
  echo "Downloading $url"
  curl --netrc-optional -L -f -sS "$url" -o "$tmp/$pod.zip"

  sha="$(shasum -a 256 "$tmp/$pod.zip" | awk '{print $1}')"
  if ! printf '%s' "$sha" | grep -Eq '^[0-9a-f]{64}$'; then
    echo "error: could not compute a valid SHA256 for $pod (got '$sha')" >&2
    exit 1
  fi
  echo "$sha" > "$tmp/$pod.sha"
  rm -f "$tmp/$pod.zip"
done

# Phase 2: patch the podspecs (all digests are known and valid at this point).
for pod in $PODS; do
  spec="$pod/$VERSION/$pod.podspec"
  sha="$(cat "$tmp/$pod.sha")"
  # Drop any existing :sha256 entries, then append exactly one with the new digest.
  sed -E \
    -e "/spec\.source[[:space:]]*=/ s/,[[:space:]]*:sha256[[:space:]]*=>[[:space:]]*'[^']*'//g" \
    -e "/spec\.source[[:space:]]*=/ s/(:http[[:space:]]*=>[[:space:]]*'[^']*')[[:space:]]*\}/\1, :sha256 => '$sha' }/" \
    "$spec" > "$tmp/$pod.podspec"

  if [ "$(grep -c "spec\.source.*:sha256 => '$sha' }" "$tmp/$pod.podspec")" -ne 1 ] || \
     [ "$(grep 'spec\.source' "$tmp/$pod.podspec" | grep -o ':sha256' | wc -l | tr -d ' ')" -ne 1 ]; then
    echo "error: failed to patch spec.source in $spec" >&2
    exit 1
  fi
  cat "$tmp/$pod.podspec" > "$spec"   # keep file mode/ownership
  echo "Updated $spec"
done
