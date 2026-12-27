#!/bin/bash
# Points a cask at its app's latest GitHub release. Does nothing if it is up to date.
#   ./update.sh couchlight brijeshbhakta30/couchlight Couchlight
set -euo pipefail
CASK="Casks/$1.rb" REPO="$2" FILE="$3"
cd "$(dirname "$0")"

LATEST="$(curl -fsSL -o /dev/null -w '%{url_effective}' "https://github.com/$REPO/releases/latest")"
VERSION="${LATEST##*/v}"
if ! [[ "$VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "The latest release has no version tag: $LATEST" >&2
  exit 1
fi
if grep -qF "version \"$VERSION\"" "$CASK"; then
  echo "$1 $VERSION is up to date."
  exit 0
fi

DMG="$(mktemp)"
URL="https://github.com/$REPO/releases/download/v$VERSION/$FILE-$VERSION.dmg"
curl -fsSL -o "$DMG" "$URL"
SHA="$(shasum -a 256 "$DMG" | cut -d ' ' -f 1)"
PUBLISHED="$(curl -fsSL "$URL.sha256" | cut -d ' ' -f 1)"
if [[ "$SHA" != "$PUBLISHED" ]]; then
  echo "The download does not match its published checksum." >&2
  exit 1
fi

sed -E -e "s/^  version \".*\"/  version \"$VERSION\"/" -e "s/^  sha256 \".*\"/  sha256 \"$SHA\"/" "$CASK" > "$DMG"
cat "$DMG" > "$CASK"
echo "$1 is now $VERSION."
