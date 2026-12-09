# Next steps

_Ultimo aggiornamento: 2026-12-04 (fase notte: fatti «tutti i prodotti» e «SEO»)_

## Da Luce

_Voci scritte da Luce dalle conversazioni. La fase giorno le sistema nelle sezioni giuste e le toglie da qui._

- [idea] P3 · Prova del collegamento fra Luce e il backlog, da togliere (Luce, 2026-12-09, da Mattia Girellini)

## Pronti per la notte

## Da approfondire (giorno)
- [tbd] P2 · Atelier carica Calendly all'apertura della pagina (`widget.js` nel markup, trovato nella notte del 2026-12-04, già così su master): contatta `calendly.com` senza clic, contro la regola «zero terze parti al caricamento», e la privacy del sito diventa inesatta. Va portato a due clic come su `/aurora/` e `/luce/`; il fallback dell'URL Calendly in pagina è ancora un vecchio indirizzo personale invece di quello di `config.js`. TBD: priorità e conferma di Mattia (fuori scope del piano «tutti i prodotti»)
- [idea] P3 · La 404 elenca Aurora, Atelier e Luce come pulsanti, ma non Cezànne, Didattica AI e Workshop (il piano chiedeva solo le chiavi di `applyConfig`)
- [idea] P3 · Loghi molto pesanti: `logo_with_tagline.png` (1,4 MB, 2816×2816) e `goldenhour-symbol.png` (0,7 MB) si mostrano a 120 e 26 px, e ogni sotto-landing ne ha una copia sua. Versioni ridotte (con nome nuovo, la cache è `immutable`) alleggerirebbero ogni pagina
- [idea] P3 · `/luce/` non parla di agenzie di marketing: la ricerca «AI per agenzie di marketing» del piano SEO non è entrata in title e description, perché la pagina non lo dice. Se è il pubblico giusto, va prima nel testo della pagina
- [idea] P3 · Articoli o blog per farsi trovare su ricerche più ampie (AI per PMI, scuola, profumerie…)

## Bloccati
- [bloccato] P3 · Nuovo nome di Cezànne: rinominare scheda, footer, pagina e `config.js`, con un 301 da `/cezanne/` al percorso nuovo — attende: il nome definitivo da Mattia. Va fatto dopo il piano «tutti i prodotti»

## Da fare a mano (solo Mattia)
- Record DNS `www` su Cloudflare, **prima** del deploy del piano SEO (serve al redirect www → goldenhourai.it e al certificato)
- Search Console e Bing Webmaster Tools: verificare il dominio (record TXT su Cloudflare), inviare la sitemap, controllare l'indicizzazione; dopo il deploy SEO provare le pagine con il Rich Results Test
- Scheda Google Business per le ricerche locali (Siena), con nome, zona e contatti uguali a quelli del sito

## In corso

## Fatti (recenti)
- [fatto] 2026-12-04 · SEO del sito (title, description, canonical, Open Graph con immagini, dati strutturati, 301 da index.html, router www, luce-landing noindex, font e titoli) → branch night/seo, unito e pushato, deploy da fare (cambiano `nginx.conf` e `docker-compose.yml`: serve `docker compose up -d --force-recreate`, e **prima** il record DNS `www`). Report: docs/night-reports/2026-12-04.md
- [fatto] 2026-12-04 · Il sito con tutti i prodotti GoldenHour (Cezànne assistente clienti, Aurora con tre moduli, Didattica AI, Workshop, via i numeri non veri) → branch night/prodotti-sito, unito e pushato, deploy da fare (cambia `nginx.conf`: serve `docker compose up -d --force-recreate`). Report: docs/night-reports/2026-12-04.md
