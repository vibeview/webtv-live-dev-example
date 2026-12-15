#!/usr/bin/env bash
# Builds the dev shell: index.html with your dev URL filled in, plus the TV's own app file.
# `vibeview dev` runs it (the development profile in vibeview.json) with VIBEVIEW_DEV_URL set.
# Usage: shell/build.sh tizen|webos  ->  shell/out/shell.wgt or shell/out/shell.ipk
set -euo pipefail
cd "$(dirname "$0")"
platform=${1:-}
case "$platform" in tizen | webos) ;; *) echo "usage: shell/build.sh tizen|webos" >&2; exit 2 ;; esac
url=${VIBEVIEW_DEV_URL:-}

rm -rf out stage && mkdir -p out stage
cp icon.png "$platform"/* stage/
if [ -n "$url" ]; then
  sed "s|VIBEVIEW_DEV_URL/|${url}|" index.html > stage/index.html
else
  # No dev URL yet (the first upload, which creates the app): a page that loads nothing.
  grep -v 'VIBEVIEW_DEV_URL' index.html > stage/index.html
fi

case "$platform" in
  tizen) (cd stage && zip -q ../out/shell.wgt ./*) ;; # unsigned: VibeView signs it at install
  webos) npx --no-install ares-package stage -o out > /dev/null && mv out/*.ipk out/shell.ipk ;;
esac
rm -rf stage
echo "shell/out/$(ls out)"
