#!/usr/bin/env python3
"""Genera i loghi ridotti in html/assets/ dalle sorgenti grandi.

Uso, dalla radice del repo:  python3 -I scripts/make-logos.py

Ogni file è largo il doppio della misura più grande a cui la pagina lo mostra
(schermi retina). I nomi contengono la larghezza: la cache dei media è
`immutable`, quindi se un logo cambia va cambiato anche il nome del file
(e i riferimenti nelle pagine), non sovrascritto.

Le sorgenti restano: `logo.png` e `logo_tagline.png` in html/assets/ possono
essere linkati da fuori. Il simbolo è nella cartella delle sorgenti qui sotto.
"""

from pathlib import Path

from PIL import Image

ROOT = Path(__file__).resolve().parent.parent
ASSETS = ROOT / "html" / "assets"
SOURCES = ROOT / "scripts" / "logos"

# (file nuovo, sorgente, larghezza in px, ritaglio del bordo trasparente)
LOGHI = [
    # hero, dal 2026-12-14: ritagliato sul disegno (la sorgente è un quadrato
    # con molto vuoto attorno), mostrato fino a 320 px di larghezza sulla main
    ("logo-tagline-640.png", ASSETS / "logo_tagline.png", 640, True),
    ("logo-tagline-400.png", ASSETS / "logo_tagline.png", 400, False),  # vecchio hero, non più usato dalle pagine
    ("symbol-80.png", SOURCES / "goldenhour-symbol.png", 80, False),  # footer sotto-landing: 26 px
    ("logo-96.png", ASSETS / "logo.png", 96, False),  # footer main: 36 px
    ("logo-512.png", ASSETS / "logo.png", 512, False),  # JSON-LD Organization (Google: almeno 112 px)
]


def main() -> None:
    for nome, sorgente, larghezza, ritaglia in LOGHI:
        with Image.open(sorgente) as im:
            im = im.convert("RGBA")  # canale alfa conservato
            if ritaglia:
                im = im.crop(im.getchannel("A").getbbox())
            altezza = round(im.height * larghezza / im.width)
            piccolo = im.resize((larghezza, altezza), Image.LANCZOS)
            dest = ASSETS / nome
            piccolo.save(dest, "PNG", optimize=True)
        print(f"{dest.relative_to(ROOT)}  {larghezza}x{altezza}  {dest.stat().st_size / 1024:.1f} KB")


if __name__ == "__main__":
    main()
