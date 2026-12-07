#!/bin/sh
# Builds two files from photo-mark.html into dist/:
#   photo-mark.html          -> for GitHub Pages / local use, with a strict Content-Security-Policy
#   photo-mark.preview.html  -> same page without the CSP meta (for hosts that inject their own runtime)
#
# Optional anonymous usage counter (GoatCounter, no cookies, counts only):
#   GOATCOUNTER=yourcode ./build.sh
# With no GOATCOUNTER the build has no counter and the CSP blocks every outgoing connection.
set -e
mkdir -p dist
python3 - "${GOATCOUNTER:-}" <<'PY'
import re, sys
code = sys.argv[1].strip()
if code and not re.fullmatch(r"[a-z0-9-]{2,40}", code):
    sys.exit("GOATCOUNTER must be the lowercase site code, e.g. photomark")
src = open('photo-mark.html', encoding='utf-8').read()

if code:
    host = f"https://{code}.goatcounter.com"
    csp = ("default-src 'none'; script-src 'unsafe-inline' https://gc.zgo.at; style-src 'unsafe-inline'; "
           f"img-src blob: data: {host}; connect-src {host}; font-src 'none'; object-src 'none'; base-uri 'none'; form-action 'none'")
    counter = f'<script data-goatcounter="{host}/count" async src="https://gc.zgo.at/count.js"></script>'
    note = ('<p class="hint" style="display:block">匿名次數統計：本頁以 GoatCounter 記錄瀏覽與處理次數，不使用 Cookie、不記錄個人資料，也不涉及你的照片。'
            '<br>Anonymous counts: this page uses GoatCounter to count visits and batches. No cookies, no personal data, never your photos.</p>')
else:
    csp = ("default-src 'none'; script-src 'unsafe-inline'; style-src 'unsafe-inline'; img-src blob: data:; "
           "connect-src 'none'; font-src 'none'; object-src 'none'; base-uri 'none'; form-action 'none'")
    counter = ''
    note = ''
meta = f'<meta http-equiv="Content-Security-Policy" content="{csp}">'

dist = src.replace('<!--CSP-->', meta).replace('<!--COUNTER-->', counter).replace('<!--COUNTER_NOTE-->', note)
open('dist/photo-mark.html', 'w', encoding='utf-8').write(dist)
prev = src.replace('<!--CSP-->\n', '').replace('<!--COUNTER-->\n', '').replace('<!--COUNTER_NOTE-->', '')
open('dist/photo-mark.preview.html', 'w', encoding='utf-8').write(prev)
print("built dist/ " + ("with GoatCounter " + code if code else "without counter"))
PY
