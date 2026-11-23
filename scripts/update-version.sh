#!/usr/bin/env bash
set -euo pipefail

VERSION_NAME="${1:?usage: update-version.sh <versionName> <versionCode>}"
VERSION_CODE="${2:?usage: update-version.sh <versionName> <versionCode>}"

sed -i.bak "s/^VERSION_NAME=.*/VERSION_NAME=$VERSION_NAME/" gradle.properties
sed -i.bak "s/^VERSION_CODE=.*/VERSION_CODE=$VERSION_CODE/" gradle.properties
rm -f gradle.properties.bak

if ! grep -q '^## \[' CHANGELOG.md; then
  echo "CHANGELOG.md missing version heading" >&2
  exit 1
fi

printf 'Updated gradle.properties to %s (%s).\n' "$VERSION_NAME" "$VERSION_CODE"
