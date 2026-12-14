# Next steps

_Ultimo aggiornamento: 2026-12-14 (fase giorno: correzioni dalla revisione di Mattia, Didattica AI diventa OnOff; prima, spostate dal backlog di Luce due voci: il video di `/luce/` e gli avvisi di candidatura finti)_

## Pronti per la notte

## Da approfondire (giorno)
- [tbd] P2 · (spostata dal backlog di Luce il 2026-12-14) Il video originale dell'ad per la pagina `/luce/` (oggi un video da WhatsApp, 478×850): è nel Drive di Golden Hour, nella cartella di Simone del 2026-10-27, `Luce_video_lancio_v14_2026-10-23.mp4` (17 MB), e ci sono gli annunci del 2026-10-25 (`Luce_annuncio1_4x5_v14`, `Luce_annuncio2_9x16`, `Luce_annuncio2_4x5`). C'è anche `Luce_video_portfolio_v3.mp4` (2026-12-01, 5,9 MB, e la versione EN). Il logo di Luce è già a posto (2026-11-21) — TBD: quale video è quello di `/luce/` (link mandati a Mattia il 2026-12-14). Se cambia, nuovo nome del file e nuovo poster: la cache dei media è `immutable`
- [idea] P3 · Schermate nuove di OnOff: quelle in `html/onoff/assets/` vengono dalla versione prima del tutor (nella tela si vedono ancora «Chiedi al tutor» e «← tutte le animazioni»). Servono schermate della pagina `#/onoff` con una conversazione vera: con nomi nuovi, perché la cache dei media è `immutable`

## Bloccati
- [bloccato] P1 · Deploy in produzione di quanto è sullo staging (prodotti, SEO, loghi leggeri, link con lo slash, 404, Calendly di Atelier). Cambiano `nginx.conf` e `docker-compose.yml`: serve `docker compose up -d --force-recreate` (vedi «Deploying» in CLAUDE.md) — attende: la revisione del sito di Mattia sullo staging, con l'elenco delle correzioni, poi la revisione di Simone. Il deploy lo fa Mattia

## Da fare a mano (solo Mattia)
- Revisione del sito su https://staging.goldenhourai.it: la prima (2026-12-14) è fatta e corretta su master; resta da guardare il risultato, poi la revisione di Simone
- Dopo il deploy: inviare la sitemap in Search Console (dominio già verificato), controllare l'indicizzazione e provare le pagine con il Rich Results Test
- Bing Webmaster Tools: verificare il dominio (si può importare da Search Console) e inviare la sitemap dopo il deploy
- Scheda Google Business per le ricerche locali (Siena), con nome, zona e contatti uguali a quelli del sito
- (spostata dal backlog di Luce il 2026-12-14, P2) Avvisi di candidatura finti: ogni 2–3 ore partono verso info@ due avvisi, «Prova Prova (example.com)» e «Prova dal modulo (example.org)» (registro di Cloudflare, 2026-10-27), probabilmente da un trigger a tempo rimasto nel progetto Apps Script delle candidature (`scripts/luce-landing-candidature.gs`) o in una sua copia di prova. Da guardare in Apps Script › Trigger e spegnere: ogni giro aggiunge anche righe finte al foglio

## Parcheggiati
- [parcheggiato] P3 · Articoli o blog per farsi trovare su ricerche più ampie (AI per PMI, scuola, profumerie…) — si riprende dopo il deploy SEO, quando Search Console dirà per quali ricerche compare il sito: scegliere i temi adesso vorrebbe dire andare alla cieca (Mattia, 2026-12-14)
- [parcheggiato] P3 · Nuovo nome di Cezànne: rinominare scheda, footer, pagina e `config.js`, con un 301 da `/cezanne/` al percorso nuovo — il cambio di nome non è in programma (Mattia, 2026-12-14)

## In corso

## Fatti (recenti)
- [fatto] 2026-12-14 · Correzioni dalla revisione di Mattia, fatte in fase giorno su master, pushate e sullo staging (deploy da fare: cambia `nginx.conf`):
  - logo dell'hero più grande su tutte le pagine (`logo-tagline-640.png`, ritagliato sul disegno);
  - Didattica AI diventa **OnOff** a `/onoff/` (cartella, `config.js`, footer, 404, sitemap, immagine OG, `nginx.conf`, `stamp-assets.sh`), con la pagina riscritta attorno al tutor e il pulsante «Apri OnOff» verso l'app; sulla main lo screenshot è diventato uno specchietto HTML della chat;
  - Aurora: testo della scheda sulla main, titoletto «Nel video · Generazione delle sostituzioni», classi prime e generatore semplificati, «Logica su misura» generica per i tre moduli;
  - Workshop: prima, durante e dopo il workshop;
  - OnOff, rifinitura: via il commento tappa per tappa, «Generata, non riletta» e l'elenco delle venti animazioni (si dice che OnOff ne genera di ogni tipo)
  - Luce: «Cosa fa Luce», knowledge base senza Notion, via «Di serie le letture…», via il questionario: i contatti con Calendly in fondo, come le altre pagine
- [fatto] 2026-12-14 · Record DNS `www` su Cloudflare (risolve; risponde 404 finché il deploy non porta il router `goldenhourai-www`) e dominio verificato in Search Console (Mattia)
- [fatto] 2026-12-14 · Verificato: tutti i branch notturni (`night/landing-luce`, `night/prodotti-sito`, `night/seo`, `night/loghi-leggeri`) sono uniti in master; il worktree `night/luce-landing` non esiste più
- [fatto] 2026-12-11 · Loghi leggeri: quattro PNG ridotti in `html/assets/` (da ~2,1 MB a 62 KB di loghi per sotto-landing), una copia sola con percorso assoluto, via le copie nelle sotto-landing → branch night/loghi-leggeri (da revisionare), unito in master, pushato e sullo staging; deploy da fare (niente `nginx.conf`: basta il pull). Report: docs/night-reports/2026-12-11.md
- [fatto] 2026-12-11 · I link verso Aurora e Atelier hanno lo slash finale (`config.js` e gli `href` di footer e schede): niente più 301 a ogni clic. Fatto in fase giorno su master, sullo staging, deploy da fare
- [fatto] 2026-12-11 · La 404 ha i pulsanti di tutti i prodotti (aggiunti Cezànne, Didattica AI e Workshop, nell'ordine del footer): fatto in fase giorno su master, sullo staging, deploy da fare
- [fatto] 2026-12-11 · Deciso con Mattia: `/luce/` resta per le PMI in generale; l'annuncio per agenzie (`/luce-landing/`) è una campagna mirata. Niente da cambiare
- [fatto] 2026-12-11 · Atelier carica Calendly solo al clic, come le altre pagine (blocco copiato da `/cezanne/`; via il vecchio URL Calendly personale): fatto in fase giorno su master, sullo staging, deploy da fare
- [fatto] 2026-12-11 · Staging su https://staging.goldenhourai.it (master, noindex, clone a parte su gn1): vedi «Staging» in CLAUDE.md
- [fatto] 2026-12-04 · SEO del sito (title, description, canonical, Open Graph con immagini, dati strutturati, 301 da index.html, router www, luce-landing noindex, font e titoli) → branch night/seo, unito e pushato, deploy da fare (cambiano `nginx.conf` e `docker-compose.yml`: serve `docker compose up -d --force-recreate`, e **prima** il record DNS `www`). Report: docs/night-reports/2026-12-04.md
- [fatto] 2026-12-04 · Il sito con tutti i prodotti GoldenHour (Cezànne assistente clienti, Aurora con tre moduli, Didattica AI, Workshop, via i numeri non veri) → branch night/prodotti-sito, unito e pushato, deploy da fare (cambia `nginx.conf`: serve `docker compose up -d --force-recreate`). Report: docs/night-reports/2026-12-04.md
