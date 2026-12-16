#!/usr/bin/env bash
# Builds the dev shell: index.html with your dev URL filled in, plus the TV's own app file
# (Samsung, LG) or as a site zip (Philips, Hisense).
# `vibeview dev` runs it (the development profile in vibeview.json) with VIBEVIEW_DEV_URL set.
# Usage: shell/build.sh tizen|webos|titanos|vidaa
#   -> shell/out/shell.wgt, shell/out/shell.ipk or shell/out/shell.zip
set -euo pipefail
cd "$(dirname "$0")"
platform=${1:-}
case "$platform" in tizen | webos | titanos | vidaa) ;; *) echo "usage: shell/build.sh tizen|webos|titanos|vidaa" >&2; exit 2 ;; esac
url=${VIBEVIEW_DEV_URL:-}

rm -rf out stage && mkdir -p out stage
cp icon.png stage/
# Samsung and LG need their app file; a Philips or Hisense site is index.html alone.
if [ -d "$platform" ]; then cp "$platform"/* stage/; fi
if [ -n "$url" ]; then
  sed "s|VIBEVIEW_DEV_URL/|${url}|" index.html > stage/index.html
else
  # No dev URL yet (the first upload, which creates the app): a page that loads nothing.
  grep -v 'VIBEVIEW_DEV_URL' index.html > stage/index.html
fi

case "$platform" in
  tizen) (cd stage && zip -q ../out/shell.wgt ./*) ;; # unsigned: VibeView signs it at install
  webos) npx --no-install ares-package stage -o out > /dev/null && mv out/*.ipk out/shell.ipk ;;
  titanos | vidaa) (cd stage && zip -q ../out/shell.zip ./*) ;;
esac
rm -rf stage
echo "shell/out/$(ls out)"
