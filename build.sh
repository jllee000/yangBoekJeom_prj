#!/bin/sh
# Builds a deployable copy of the app into ./deploy
# (index.html here is the claude.ai artifact body; this wraps it in a full HTML document
#  and adds the favicon + link-preview tags that only make sense on the real domain)
set -e
cd "$(dirname "$0")"
SITE_URL="${SITE_URL:-https://yangboekjeom.vercel.app}"
TITLE="양아띠's 양복점"
# share image: 1200x675 JPEG; ?v= changes whenever the file changes so KakaoTalk etc. re-fetch it
OG_W=1200
OG_H=675
OG_VER="$(cksum img/brand/og.jpg | cut -d' ' -f1)"
OG_IMG="${SITE_URL}/img/brand/og.jpg?v=${OG_VER}"
DESC="2027 정미년, 양아띠가 복을 부쳐줄게. 친구·애인에게 보낼 맞춤 부적을 만들어 카톡으로 보내보세요."

rm -rf deploy
mkdir -p deploy
cp -R img deploy/img
rm -f deploy/img/shop.webp
cp img/brand/favicon-32.png deploy/favicon.png
{
  printf '%s\n' '<!doctype html>' '<html lang="ko">' '<head>' \
    '<meta charset="utf-8">' \
    '<meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover">' \
    "<title>${TITLE}</title>" \
    "<meta name=\"description\" content=\"${DESC}\">" \
    '<meta name="theme-color" content="#1B120E">' \
    '<link rel="icon" type="image/png" sizes="32x32" href="/img/brand/favicon-32.png">' \
    '<link rel="icon" type="image/png" sizes="192x192" href="/img/brand/icon-192.png">' \
    '<link rel="apple-touch-icon" href="/img/brand/apple-touch-icon.png">' \
    '<meta property="og:type" content="website">' \
    "<meta property=\"og:site_name\" content=\"${TITLE}\">" \
    "<meta property=\"og:title\" content=\"${TITLE}\">" \
    "<meta property=\"og:description\" content=\"${DESC}\">" \
    "<meta property=\"og:url\" content=\"${SITE_URL}/\">" \
    "<meta property=\"og:image\" content=\"${OG_IMG}\">" \
    "<meta property=\"og:image:secure_url\" content=\"${OG_IMG}\">" \
    '<meta property="og:image:type" content="image/jpeg">' \
    "<meta property=\"og:image:width\" content=\"${OG_W}\">" \
    "<meta property=\"og:image:height\" content=\"${OG_H}\">" \
    '<meta property="og:locale" content="ko_KR">' \
    '<meta name="twitter:card" content="summary_large_image">' \
    "<meta name=\"twitter:image\" content=\"${OG_IMG}\">" \
    '<style>:root{padding-top:env(safe-area-inset-top,0px);padding-bottom:env(safe-area-inset-bottom,0px)}body{margin:0;font-size:14px}img{max-width:100%}[hidden]{display:none!important}</style>' \
    '</head>' '<body>'
  cat index.html
  printf '\n%s\n' '</body>' '</html>'
} > deploy/index.html
echo "deploy/ ready"
