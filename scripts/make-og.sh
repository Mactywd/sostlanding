#!/usr/bin/env bash
# Genera le immagini Open Graph (1200x630, JPEG) in html/assets/og/.
#
# Ogni immagine si rende da scripts/og/template.html con chromium headless, poi
# ffmpeg la converte in JPEG. I testi stanno nella tabella qui sotto.
#
# ATTENZIONE: nginx serve le immagini come `immutable` per un anno. Se
# un'immagine cambia, cambia anche il nome del file (es. aurora-2.jpg) e
# l'og:image della pagina, altrimenti Cloudflare e i social tengono la vecchia.
#
# Lo screenshot passa da una cartella dentro il repo e non da /tmp: chromium
# installato come snap non vede la /tmp di sistema.
set -euo pipefail
cd "$(dirname "$0")/.."

CHROME=${CHROME:-chromium-browser}
OUT=html/assets/og
TMP=scripts/og/.render
mkdir -p "$OUT" "$TMP"
trap 'rm -rf "$TMP"' EXIT

urlenc() { python3 -c 'import sys, urllib.parse; print(urllib.parse.quote(sys.argv[1]))' "$1"; }

render() {          # render <file> <tema> <occhiello> <nome> <riga>
  local file="$1" theme="$2" kicker="$3" name="$4" line="$5" url
  url="file://$PWD/scripts/og/template.html?theme=$theme&kicker=$(urlenc "$kicker")&name=$(urlenc "$name")&line=$(urlenc "$line")"
  "$CHROME" --headless --no-sandbox --hide-scrollbars --force-device-scale-factor=1 \
    --window-size=1200,630 --virtual-time-budget=3000 \
    --screenshot="$PWD/$TMP/$file.png" "$url" >/dev/null 2>&1
  ffmpeg -loglevel error -y -i "$TMP/$file.png" -q:v 3 "$OUT/$file.jpg"
  echo "  $OUT/$file.jpg ($(stat -c %s "$OUT/$file.jpg") byte)"
}

echo "Immagini Open Graph:"
render home         gold  "Siena · Toscana"          "AI per le PMI"   "Workshop in azienda, audit dei processi e sviluppo su misura."
render aurora       green "Gestionale per le scuole" "Aurora"          "Sostituzioni dei docenti, classi prime e orario scolastico."
render atelier      green "Luxury & Retail"          "Atelier"         "Dal racconto del cliente a un profilo olfattivo personalizzato."
render luce         luce  "Assistente AI in Slack"   "Luce"            "Risponde nei canali, prepara report e file, per le PMI."
render cezanne      green "Assistente clienti"       "Cezànne"         "La chat sul sito che risponde dai contenuti approvati."
render didattica    green "Per scuole e docenti"     "Didattica AI"    "Animazioni interattive di matematica, a tappe e in 3D."
render workshop     green "Education"                "Workshop"        "L'intelligenza artificiale in azienda, per dirigenza e staff."
render privacy      gold  "Golden Hour AI"           "Privacy"         "Che dati raccoglie il sito e cosa succede quando ci scrivi."
render luce-privacy luce  "Luce"                     "Privacy"         "Quali dati tratta Luce, chi li elabora e per quanto tempo."
render luce-termini luce  "Luce"                     "Termini"         "Le condizioni d'uso di Luce."
echo "Fatto."
