# Next steps

_Ultimo aggiornamento: 2026-12-11 (fase notte: «Loghi leggeri» fatto, unito, pushato e sullo staging)_

## Pronti per la notte

## Da approfondire (giorno)
- [idea] P3 · Articoli o blog per farsi trovare su ricerche più ampie (AI per PMI, scuola, profumerie…)
- [tbd] P3 · Completare la «File structure» di `CLAUDE.md` con i loghi nuovi (`logo-tagline-400.png`, `symbol-80.png`, `logo-96.png`, `logo-512.png`), `scripts/make-logos.py` e `scripts/logos/`: la notte ha tolto le righe delle copie cancellate, ma le aggiunte sono state rifiutate dai permessi della sessione. Testo pronto nel report 2026-12-11. TBD: lo fa Mattia o una sessione giorno

## Bloccati
- [bloccato] P3 · Nuovo nome di Cezànne: rinominare scheda, footer, pagina e `config.js`, con un 301 da `/cezanne/` al percorso nuovo — attende: il nome definitivo da Mattia. Va fatto dopo il piano «tutti i prodotti»

## Da fare a mano (solo Mattia)
- Record DNS `www` su Cloudflare, **prima** del deploy del piano SEO (serve al redirect www → goldenhourai.it e al certificato)
- Search Console e Bing Webmaster Tools: verificare il dominio (record TXT su Cloudflare), inviare la sitemap, controllare l'indicizzazione; dopo il deploy SEO provare le pagine con il Rich Results Test
- Scheda Google Business per le ricerche locali (Siena), con nome, zona e contatti uguali a quelli del sito

## In corso

## Fatti (recenti)
- [fatto] 2026-12-11 · Loghi leggeri: quattro PNG ridotti in `html/assets/` (da ~2,1 MB a 62 KB di loghi per sotto-landing), una copia sola con percorso assoluto, via le copie nelle sotto-landing → branch night/loghi-leggeri (da revisionare), unito in master, pushato e sullo staging; deploy da fare (niente `nginx.conf`: basta il pull). Report: docs/night-reports/2026-12-11.md
- [fatto] 2026-12-11 · I link verso Aurora e Atelier hanno lo slash finale (`config.js` e gli `href` di footer e schede): niente più 301 a ogni clic. Fatto in fase giorno su master, sullo staging, deploy da fare
- [fatto] 2026-12-11 · La 404 ha i pulsanti di tutti i prodotti (aggiunti Cezànne, Didattica AI e Workshop, nell'ordine del footer): fatto in fase giorno su master, sullo staging, deploy da fare
- [fatto] 2026-12-11 · Deciso con Mattia: `/luce/` resta per le PMI in generale; l'annuncio per agenzie (`/luce-landing/`) è una campagna mirata. Niente da cambiare
- [fatto] 2026-12-11 · Atelier carica Calendly solo al clic, come le altre pagine (blocco copiato da `/cezanne/`; via il vecchio URL Calendly personale): fatto in fase giorno su master, sullo staging, deploy da fare
- [fatto] 2026-12-11 · Staging su https://staging.goldenhourai.it (master, noindex, clone a parte su gn1): vedi «Staging» in CLAUDE.md
- [fatto] 2026-12-04 · SEO del sito (title, description, canonical, Open Graph con immagini, dati strutturati, 301 da index.html, router www, luce-landing noindex, font e titoli) → branch night/seo, unito e pushato, deploy da fare (cambiano `nginx.conf` e `docker-compose.yml`: serve `docker compose up -d --force-recreate`, e **prima** il record DNS `www`). Report: docs/night-reports/2026-12-04.md
- [fatto] 2026-12-04 · Il sito con tutti i prodotti GoldenHour (Cezànne assistente clienti, Aurora con tre moduli, Didattica AI, Workshop, via i numeri non veri) → branch night/prodotti-sito, unito e pushato, deploy da fare (cambia `nginx.conf`: serve `docker compose up -d --force-recreate`). Report: docs/night-reports/2026-12-04.md
