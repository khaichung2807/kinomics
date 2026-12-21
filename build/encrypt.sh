#!/usr/bin/env bash
# Encrypts an unencrypted viewer file into ./index.html with the Ang Lab lock screen.
# Usage: build/encrypt.sh path/to/unencrypted.html
# The password is requested interactively (or read from STATICRYPT_PASSWORD).
set -euo pipefail
src="$(realpath "$1")"
repo="$(cd "$(dirname "$0")/.." && pwd)"
tmp="$(mktemp -d)"
cp "$src" "$tmp/index.html"
cd "$tmp"
npx --yes staticrypt@3.5.4 index.html -d out --short --remember 30 \
  -t "$repo/build/password_template.html" \
  --template-title "Ang Lab | Restricted page" \
  --template-instructions "This page holds unpublished data from the Ang Lab. Enter the password to view it." \
  --template-button "View" --template-placeholder "Password" \
  --template-remember "Remember me on this device for 30 days" \
  --template-error "Incorrect password." \
  --template-color-primary "#1E407C" --template-color-secondary "#E9EDF3"
cp out/index.html "$repo/index.html"
rm -rf "$tmp"
echo "Wrote $repo/index.html"
