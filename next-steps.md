# Next steps

_Ultimo aggiornamento: 2026-12-04 (fase notte: fatto «tutti i prodotti», aggiunta la voce su Calendly in Atelier)_

## Pronti per la notte
- [pronto] P3 · SEO del sito: title, description, canonical, Open Graph, dati strutturati, redirect da www e da index.html, luce-landing noindex → docs/plans/2026-12-04-seo.md (dopo il piano «tutti i prodotti»; merge e push autorizzati, deploy no)

## Da approfondire (giorno)
- [tbd] P2 · Atelier carica Calendly all'apertura della pagina (`widget.js` nel markup, trovato nella notte del 2026-12-04, già così su master): contatta `calendly.com` senza clic, contro la regola «zero terze parti al caricamento», e la privacy del sito diventa inesatta. Va portato a due clic come su `/aurora/` e `/luce/`; il fallback dell'URL Calendly in pagina è ancora un vecchio indirizzo personale invece di quello di `config.js`. TBD: priorità e conferma di Mattia (fuori scope del piano «tutti i prodotti»)
- [idea] P3 · La 404 elenca Aurora, Atelier e Luce come pulsanti, ma non Cezànne, Didattica AI e Workshop (il piano chiedeva solo le chiavi di `applyConfig`)
- [idea] P3 · Articoli o blog per farsi trovare su ricerche più ampie (AI per PMI, scuola, profumerie…)

## Bloccati
- [bloccato] P3 · Nuovo nome di Cezànne: rinominare scheda, footer, pagina e `config.js`, con un 301 da `/cezanne/` al percorso nuovo — attende: il nome definitivo da Mattia. Va fatto dopo il piano «tutti i prodotti»

## Da fare a mano (solo Mattia)
- Record DNS `www` su Cloudflare, **prima** del deploy del piano SEO (serve al redirect www → goldenhourai.it e al certificato)
- Search Console e Bing Webmaster Tools: verificare il dominio (record TXT su Cloudflare), inviare la sitemap, controllare l'indicizzazione; dopo il deploy SEO provare le pagine con il Rich Results Test
- Scheda Google Business per le ricerche locali (Siena), con nome, zona e contatti uguali a quelli del sito

## In corso

## Fatti (recenti)
- [fatto] 2026-12-04 · Il sito con tutti i prodotti GoldenHour (Cezànne assistente clienti, Aurora con tre moduli, Didattica AI, Workshop, via i numeri non veri) → branch night/prodotti-sito, unito e pushato, deploy da fare (cambia `nginx.conf`: serve `docker compose up -d --force-recreate`). Report: docs/night-reports/2026-12-04.md
