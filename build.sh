#!/bin/sh
# Builds a deployable copy of the app into ./deploy
# (index.html here is the claude.ai artifact body; this wraps it in a full HTML document)
set -e
cd "$(dirname "$0")"
rm -rf deploy
mkdir -p deploy
cp -R img deploy/img
rm -f deploy/img/shop.webp
{
  printf '%s\n' '<!doctype html>' '<html lang="ko">' '<head>' \
    '<meta charset="utf-8">' \
    '<meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover">' \
    '<style>:root{padding-top:env(safe-area-inset-top,0px);padding-bottom:env(safe-area-inset-bottom,0px)}body{margin:0;font-size:14px}img{max-width:100%}[hidden]{display:none!important}</style>' \
    '</head>' '<body>'
  cat index.html
  printf '\n%s\n' '</body>' '</html>'
} > deploy/index.html
echo "deploy/ ready"
