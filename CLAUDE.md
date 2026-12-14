# GoldenHour AI — Landing Pages

## Overview

Single nginx container serving the main landing and the product pages under the same domain, managed via Docker Compose + Traefik on a VPS.

- **Main:** `https://goldenhourai.it` → GoldenHour AI corporate landing
- **Aurora:** `https://goldenhourai.it/aurora/` → gestionale per le scuole in tre moduli: sostituzioni, classi prime e generatore d'orario (dal 2026-12-04; prima la pagina parlava solo delle sostituzioni)
- **Cezànne:** `https://goldenhourai.it/cezanne/` → l'assistente clienti: la chat sul sito di un'azienda che risponde dai contenuti approvati e qualifica le richieste (vedi «Cezànne» più sotto)
- **OnOff:** `https://goldenhourai.it/onoff/` → il tutor di matematica in chat che apre, spiega e crea animazioni interattive, per studenti e docenti (fino al 2026-12-14 «Didattica AI» a `/didattica/`, mai andata in produzione: niente 301). Il prodotto è `~/coding/scuola/didatticaai`, l'app sta su `onoff.goldenhourai.it` (chiave `urlOnoffApp`, pulsante «Apri OnOff»). Lo specchietto replica la chat vera (`src/onoff/ChatOnOff.tsx`); nella tela c'è una schermata vera
- **Workshop:** `https://goldenhourai.it/workshop/` → i workshop sull'AI in azienda (passo 01 del Metodo), formato su misura
- **Atelier:** `https://goldenhourai.it/atelier/` → product landing luxury & retail
- **Luce:** `https://goldenhourai.it/luce/` → landing di Luce, l'assistente AI in Slack (video, cosa fa e prenotazione; il questionario di tre domande è stato tolto il 2026-12-14), con le proprie pagine legali sotto `/luce/privacy/` e `/luce/termini/`
- **Luce, annunci:** `https://goldenhourai.it/luce-landing/` → la pagina a cui portano gli annunci dal 2026-10-26, disegnata da Simone: un modulo «Prenota una demo» (la stessa promessa dell'annuncio) per il programma pilota. Dal 2026-10-31 il modulo va a passi, una domanda per volta (persone, brand, Slack, sito, nome, email), con la barra di avanzamento; le risposte restano in `sessionStorage` finché la scheda è aperta, così ricaricando si riparte dalla prima domanda senza risposta. Le richieste vanno a uno script Google Apps Script (`scripts/luce-landing-candidature.gs`) che aggiunge una riga al foglio condiviso, avvisa noi e manda una conferma a chi ha scritto. Il campo trappola per i bot non deve avere un nome che ricordi un dato personale: si chiamava `indirizzo`, l'autocompletamento di Chrome lo riempiva e lo script scartava in silenzio le richieste vere. La privacy del modulo è la sezione `#candidature` di `/privacy/` (la privacy del sito), non `/luce/privacy/`, che riguarda il prodotto. È `noindex, follow` e non sta in sitemap (vedi «SEO»)

Il vecchio path `/sostituzioni` (nome del prodotto prima del rebrand) è servito da un 301 permanente verso `/aurora/`. Non rimuoverlo: esistono link esterni e risultati di ricerca che lo puntano.

Allo stesso modo `/gos/` e tutto quello che sta sotto (Luce si chiamava GoldenHour OS fino al 2026-10-23) rispondono 301 verso lo stesso percorso sotto `/luce/`. Non rimuoverlo: la schermata di consenso di Google cita `/gos/privacy/` e `/gos/termini/`.

## File structure

```
html/
  index.html              # GoldenHour AI main landing (standalone, production-ready)
  404.html                # Pagina di errore, servita da error_page (noindex)
  robots.txt              # Tutto indicizzabile + rimando alla sitemap
  sitemap.xml             # Dieci URL scritti a mano: aggiornare <lastmod> a mano
  shared.css              # Design system condiviso (token, navbar, footer, pulsanti)
  assets/
    logo-tagline-640.png  # Logo con payoff ritagliato sul disegno: hero della main (320 px) e delle sotto-landing (240 px) (generato da scripts/make-logos.py)
    logo-tagline-400.png  # Vecchio hero (quadrato con molto vuoto attorno), non più usato dalle pagine
    symbol-80.png         # Simbolo: footer delle sotto-landing (idem)
    logo-96.png           # Logo quadrato: footer della main (idem)
    logo-512.png          # Logo quadrato: "logo" del JSON-LD Organization (idem)
    logo.png              # Sorgente 2816 px del logo quadrato, non più usata dalle pagine (può essere linkata da fuori: non cancellare)
    logo_tagline.png      # Sorgente 2816 px del logo con payoff, idem
    config.js             # Configurazione centralizzata (email, URL, link social)
    og/                   # Immagini Open Graph 1200x630, una per pagina (generate da scripts/make-og.sh)
  aurora/
    index.html            # Aurora product landing
    styles.css            # Aurora stylesheet
    assets/
      demoshort.mp4        # Hero demo video
  luce/
    index.html            # Landing di Luce (video, cosa fa, contatti con Calendly a due clic)
    styles.css            # Stili di Luce: in testa i colori campionati dal video
    legal.css             # Aggiunte alle pagine legali (liste, tabelle, riquadro bozza)
    privacy/index.html    # Privacy del prodotto (diversa da /privacy/, che copre il sito)
    termini/index.html    # Condizioni d'uso del prodotto
    assets/
      luce-portfolio-v3.mp4         # Video di presentazione di Simone (Luce_video_portfolio_v3, quadrato 900 px, H.264 + AAC, faststart, ~2,6 MB); prima c'era il video verticale dell'annuncio, luce-demo.mp4
      luce-portfolio-v3-poster.jpg  # Un fotogramma (a 12 s), mostrato prima che il video parta
  luce-landing/
    index.html            # Landing degli annunci (di Simone): CSS e JS inline, Archivo + Instrument Serif da /assets/fonts.css
  cezanne/                # Assistente clienti: index.html, styles.css
  onoff/                  # OnOff (ex Didattica AI): index.html, styles.css
    assets/               # Tre schermate JPEG dell'app vera (solido-di-rotazione, superfici-sezioni, gusci-cilindrici)
  workshop/               # Workshop: index.html, styles.css

nginx.conf                # Nginx routing: / → main, /aurora/ e /luce/ → prodotti, 301 legacy e da /cezanne, /onoff, /workshop senza slash
docker-compose.yml        # Traefik labels for goldenhourai.it
docker-compose.staging.yml # Staging su staging.goldenhourai.it (vedi «Staging»)
template.html             # Scheletro per nuove sotto-landing. Fuori da html/: non va servito
scripts/rotate-logs.sh    # Rotazione log a 30 giorni, da cron sull'host
scripts/fetch-fonts.py    # Genera assets/fonts.css (vedi «Terze parti»: non rieseguirlo dentro html/assets)
scripts/luce-landing-candidature.gs  # Copia versionata dello script Apps Script delle candidature (gira su Google, non qui)
scripts/make-og.sh        # Rigenera html/assets/og/*.jpg da scripts/og/template.html (chromium headless + ffmpeg)
scripts/make-logos.py     # Rigenera i loghi ridotti in html/assets/ (Pillow: python3 -I scripts/make-logos.py); nomi nuovi se cambiano
scripts/logos/            # Sorgente del simbolo (1122 px), fuori da html/: non va servita
logs/                     # Log di nginx sul server (gitignored, creata dal bind mount)
```

## Architecture

One `nginx:alpine` container mounts `./html` as webroot. Traefik (external, pre-existing on VPS) handles TLS termination and routing by hostname.

`nginx.conf` routes:
- `/sostituzioni` e `/sostituzioni/<qualsiasi cosa>` → 301 permanente → `/aurora/…` (legacy, vedi sotto)
- `/gos` e `/gos/<qualsiasi cosa>` → 301 permanente → `/luce/…`, con la query string (legacy, vedi sotto)
- `/luce` → 301 → `/luce/` (con la query string: gli `utm_*` dell'annuncio non si perdono)
- `/luce/` → `try_files` against `html/luce/`
- `/aurora` → 301 → `/aurora/`
- `/cezanne`, `/onoff`, `/workshop` e `/luce-landing` → 301 verso la versione con lo slash, con la query string; le pagine le serve `location /`
- `/aurora/` → `try_files` against `html/aurora/`
- `/atelier/` → `try_files` against `html/atelier/`
- `/` → `try_files` against `html/`

I redirect legacy sono `location ~ ^/sostituzioni/(.*)$` e `location ~ ^/gos/(.*)$` e **devono restare prima** dei `location` regex per `css|js` e per i media: nginx sceglie il primo regex che matcha in ordine di definizione, quindi spostandoli più in basso i vecchi URL degli asset finirebbero in 404 invece che sul redirect.

Il video di Luce (`html/luce/assets/luce-portfolio-v3.mp4`) passa dal `location` dei media, non da `/luce/`: è servito con cache di un anno (`immutable`) e con le richieste `Range` (206). **Se si sostituisce il video, si cambia anche il nome del file** (e il `src` nella pagina), altrimenti Cloudflare e i browser continuano a servire quello vecchio.

## Design system

### GoldenHour main landing (`html/index.html`)
- Fonts: Playfair Display (serif headings), Inter (body), Inter Tight (navbar brand), JetBrains Mono (mono)
- Palette: cream `#FAF7F0`, gold `#D4A23B`, forest `#2E6B3D`, ink `#1F1A14`
- Features: IT/EN language toggle, dark/light theme toggle, dynamic contact form
- CSS e JS inline nel file (non carica `shared.css`)
- **Source of truth:** `html/index.html` (i file `Golden Hour Landing/` sono stati rimossi)

### Sotto-landing (`html/aurora/`, `html/atelier/`, `html/luce/`, `html/cezanne/`, `html/onoff/`, `html/workshop/`)
- Fonts: Inter Tight (body), Source Serif 4 italic (usato con parsimonia, vedi Regole editoriali)
- Palette: green-based, dark/light theme toggle via `data-theme` attribute
- Caricano `../shared.css` + il proprio `styles.css`
- Struttura comune: hero → cosa fa → come funziona → sezione specifica del prodotto → contatti
- **Luce** ridefinisce i token di `shared.css` in testa a `html/luce/styles.css` con i colori del video dell'annuncio (crema, verde pallido, verde bosco, oro, verde notte per il tema scuro): l'elenco con i valori campionati sta nel commento in cima al file e vale anche per la web app. L'hero ha due colonne da 900 px in su (testo a sinistra, video quadrato a destra); su telefono il video sta sotto il testo dell'hero. I video dell'annuncio (`Luce_video_lancio_v14`, `Luce_annuncio…`) sono quelli del pilota: su `/luce/` va il video di presentazione

## Key content alignment

The GoldenHour main landing's education product card (section `#products`) references the same product as the `/aurora` landing. Keep these in sync:
- Product name: **Aurora** (ex "Sostituzioni")
- Metrics: **1h+ → 5min** risparmiate ogni mattina / **<10 sec** per generare il piano
- Quote attribution: **Sergio Valentini, Liceo Scientifico Galileo Galilei, Siena**: citazione reale e autorizzata (Mattia, 2026-12-04), come le due metriche
- CTA button links to `/aurora/`
- La scheda e la pagina presentano i **tre moduli** (sostituzioni, classi prime, generatore d'orario) allo stesso livello, tutti disponibili. Gli specchietti di `/aurora/` replicano schermate vere: il tabellone di Classi Prime (`frontend/src/components/ClassiPrime/`) e «Modifica Orario» (`frontend/src/components/Orario/`), cioè l'orario della scuola in cui il generatore pubblica il risultato. Il generatore non ha una schermata propria: non disegnarne una inventata
- Il video dell'hero di `/aurora/` mostra solo le sostituzioni, e lo dice il titoletto sopra («Nel video · Generazione delle sostituzioni»). La sezione «Logica su misura» parla dei criteri in generale, per tutti e tre i moduli: niente elenchi di regole di un modulo solo
- Lo specchietto del prodotto (`.subs-*` in `html/index.html`) replica la schermata "Genera Sostituzioni" dell'app reale (`~/coding/scuola/sostituzioni`, componente `frontend/src/components/Sostituzioni/`). Se cambia la UI dell'app, aggiornare qui.

### "sostituzioni" come nome comune

Il rebrand riguarda il **nome del prodotto**, non la parola italiana. Nel copy delle pagine "sostituzioni" resta corretto quando indica la cosa ("genera il piano di sostituzioni della giornata", "3 classi · 5 sostituzioni"), così come restano invariati i nomi delle schermate replicate dall'app reale ("Genera Sostituzioni") e le classi CSS `.subs-*`. Non sostituire meccanicamente la parola con "Aurora".

## Regole editoriali

Le pagine devono **illustrare** il prodotto, non convincere. Registro da documentazione, non da brochure.

- **Niente em dash (`—`) nel testo visibile** di nessuna pagina. Usare `·` come separatore, oppure `:`/virgola nella prosa. Nei commenti di codice sono ammesse.
- **Niente titoli a due tempi in antitesi** ("Tutto il necessario, / niente di superfluo"). Un `h2` è una frase dichiarativa semplice che dice di cosa parla la sezione.
- **Niente chiuse a effetto** ("Ha pianto.", "è stata una rivoluzione", "Il ricordo non si perde"). Se una frase esiste per l'enfasi e non per l'informazione, va tolta.
- **Niente testimonianze inventate.** Le citazioni vanno usate solo se reali e attribuibili; finché non ci sono, la sezione non esiste. Un placeholder dichiarato (come sulla main landing) è accettabile, cinque nomi di fantasia no.
- **Numeri veri o niente numeri.** Evitare metriche decorative (`∞`, `0 fogli Excel`). È il motivo per cui le schede di Luce, Cezànne e OnOff su `html/index.html` non hanno `.metric-row` né `.case-quote`: non ci sono ancora numeri misurati né una citazione reale e attribuibile, e una scheda più corta è preferibile a due metriche inventate. Quando ci saranno, si aggiungono. Il 2026-12-04 sono state tolte le metriche di Cezànne («3h → 10min», «+15%»), la citazione di Atelier (Note del Chianti) e la metrica «3 formati»: non erano vere. Restano metriche e citazione di Aurora e la metrica Atelier «5 min», che sono reali.
- Preferire il contenuto verificabile e specifico del prodotto alla persuasione.
- **Non presentare come fisso ciò che è configurabile.** La generazione delle sostituzioni (Aurora) e il listino/formati (Atelier) si definiscono cliente per cliente: le pagine descrivono *cosa* si configura, mai *quale* sia la configurazione. Niente ordini di priorità dichiarati, niente taglie o prezzi in vetrina.

### Tipografia, corsivo e colore

- **Display face: Playfair Display**, la stessa famiglia dei titoli della landing principale: è ciò che tiene insieme le tre pagine. Usata **solo** per l'`h1` dell'hero delle sotto-landing, cioè il nome del prodotto (`--font-display`, regola `.hero h1` in `shared.css`), a peso 700 perché lì è un wordmark. Sulla main landing resta a peso 500 per i titoli, che sono frasi. È l'unico punto in cui le sotto-landing alzano la voce: non estenderla a `h2`, `h3` o al corpo, che restano Inter Tight.
- `.serif-it` (Source Serif 4 corsivo) è un inciso **discreto**: ammesso nel payoff del footer e nei nomi propri dentro i mockup (es. il nome del profumo). **Mai nei titoli di sezione.**
- `.accent` è `--text-muted`, non un colore vivo. Non colorare i titoli.
- `.eyebrow` è un'etichetta di testo maiuscoletto, non una pillola colorata.
- Verde e oro restano per gli elementi interattivi (bottoni, link, icone), non per la tipografia dei titoli.
- I "specchietti" prodotto (`.pv`) restano in italiano anche con lingua EN attiva: sono repliche di schermate reali, non copy di marketing. Non aggiungere `data-i18n` al loro interno.

## Deploying

Produzione: host **gn1**, repo in `/home/gh/sites/ghlanding`, container `goldenhourai`. Il dominio sta dietro Cloudflare.

```bash
# 1. In locale, se hai toccato un .css
./stamp-assets.sh          # aggiorna ?v=<hash> nei <link>, poi committa

# 2. Push
git push origin master

# 3. Sul server
ssh gn1 'cd /home/gh/sites/ghlanding && git pull --ff-only origin master'
ssh gn1 'docker exec goldenhourai nginx -t && docker exec goldenhourai nginx -s reload'

# 3-bis. Solo se hai toccato nginx.conf o docker-compose.yml (vedi trappola 1)
ssh gn1 'cd /home/gh/sites/ghlanding && docker compose up -d --force-recreate'
```

### Staging

`https://staging.goldenhourai.it` mostra `master` prima del deploy (dal 2026-12-11). Gira su gn1 in `/home/gh/sites/ghlanding-staging`, un clone a parte con `docker-compose.staging.yml` (container `goldenhourai-staging`): la produzione non si tocca. Il DNS è il jolly `*.goldenhourai.it` di Cloudflare. È aperto a chi ha il link ma `noindex` (header `X-Robots-Tag` da Traefik). Per aggiornarlo:

```bash
ssh gn1 'cd /home/gh/sites/ghlanding-staging && git pull --ff-only origin master && docker compose -f docker-compose.staging.yml up -d --force-recreate'
```

Il redirect `www` e i log su file esistono solo in produzione.

`docker-compose.yml` contiene anche le etichette di Traefik, compreso il router `goldenhourai-www` (redirect `www` → dominio principale, vedi «SEO»): anche cambiando solo quel file serve il passo 3-bis, perché `up -d` senza `--force-recreate` non rilegge le etichette di un container che risulta «Running».

Il VPS deve avere la rete Docker `web` gia' esistente e un Traefik attivo con certresolver `letsencrypt`.

### Due trappole, entrambe gia' costate un deploy rotto

**1. Se cambi `nginx.conf`, il reload non basta: serve `docker compose up -d --force-recreate`.**
Senza `--force-recreate`, se `docker-compose.yml` non e' cambiato, `up -d` risponde «Running» e non ricrea niente: il 2026-10-26 gli inode dopo `up -d` erano ancora diversi.
`nginx.conf` e' montato come *singolo file*. `git pull` non modifica il file sul posto, lo sostituisce creando un nuovo inode, e il bind mount del container resta agganciato a quello vecchio. Risultato: `nginx -s reload` rilegge una config che non e' piu' quella su disco, in silenzio. `html/` invece e' montata come directory, quindi le modifiche ai contenuti passano sempre.
Verifica: `docker exec goldenhourai stat -c %i /etc/nginx/conf.d/default.conf` deve coincidere con `stat -c %i /home/gh/sites/ghlanding/nginx.conf`. `up -d --force-recreate` invece di `restart` perche' ricrea il container: serve se e' cambiato anche `docker-compose.yml`, e va bene in entrambi i casi.

**2. Cambiando un CSS, esegui `./stamp-assets.sh` prima di committare.**
Le pagine HTML sono servite `no-store` (sempre fresche), i CSS no. Senza una query string nuova, Cloudflare e i browser continuano a servire il CSS precedente: si ottiene **HTML nuovo con CSS vecchio**, cioe' pagine senza stile, non semplicemente pagine diverse. Lo script mette `?v=<hash del contenuto>` nei `<link>`, cambiando la chiave di cache. E' idempotente: se il CSS non e' cambiato, l'hash resta lo stesso.
Verifica dopo il deploy: `curl -s https://goldenhourai.it/aurora/ | grep stylesheet` deve mostrare gli hash correnti dei file locali.

### Log

`./logs` e' montata su `/var/log/nginx`. Senza quel mount i log finirebbero nel json-file di Docker, che qui non aveva rotazione e cresceva senza limite. **La privacy dichiara 30 giorni**, e a farli rispettare e' `scripts/rotate-logs.sh` dalla crontab dell'utente `gh`:

```
17 4 * * * /home/gh/sites/ghlanding/scripts/rotate-logs.sh >/dev/null 2>&1
```

Cambiare il termine significa cambiarlo in tre posti: lo script, il commento in `nginx.conf` e il testo di `html/privacy/`. Se divergono, l'informativa diventa una dichiarazione falsa.

### Sitemap e verifica OAuth

`html/sitemap.xml` elenca dieci URL e ha le `<lastmod>` scritte a mano: vanno aggiornate quando il contenuto di una pagina cambia davvero. Una data ferma e' meglio di una sbagliata, perche' Google smette di fidarsi di `lastmod` se lo trova inattendibile. Gli URL elencati devono rispondere **200, mai 301**: niente varianti senza slash finale.

Il §4 di `html/luce/privacy/` contiene la dichiarazione **Limited Use** con il richiamo esplicito alla Google API Services User Data Policy, in italiano e in inglese. Non e' prosa: e' la formula che la verifica OAuth di Google cerca, e senza quella la richiesta viene respinta. Non riscriverla ne' accorciarla.

## Cezànne

Fino al 2026-12 era un concierge per l'hospitality; ora è l'**assistente clienti**: la chat sul sito di un'azienda che risponde solo dai contenuti approvati, fa le domande di qualificazione e manda il riepilogo della richiesta al referente. Etichetta del settore: «Assistente clienti» (EN «Customer assistant»), nella scheda e nel footer.

- Il primo cliente (il progetto `~/coding/ais/goldenhour/13protein`) **non si nomina**: niente nome, logo, link, settore riconoscibile o contenuti suoi. Gli specchietti usano un'azienda di fantasia.
- Le capacità descritte vengono da quel progetto, in forma generica: bolla da aggiungere al sito (plugin WordPress), risposte da FAQ approvate e pagine del sito, divieti, domande di qualificazione, priorità, referenti per paese o lingua, pannello con valutazioni e resoconto.
- **Il nome cambierà**: è una voce di `next-steps.md` in attesa del nome definitivo (scheda, footer, pagina, `config.js` e un 301 da `/cezanne/`).

## SEO

Aggiunta il 2026-12-04 (piano `docs/plans/2026-12-04-seo.md`). Il sito è **solo in italiano** per i motori di ricerca: il toggle IT/EN della main landing cambia il testo nel browser, ma niente pagine `/en/` e niente `hreflang`.

### Cosa deve avere ogni pagina indicizzabile

Una pagina nuova non è finita finché non ha tutto questo (il blocco pronto sta in `template.html`):

- `<title>` (al massimo ~60 caratteri) e `<meta name="description">` (120-155), **unici** fra le pagine, scritti per la ricerca della categoria del prodotto e con le stesse regole editoriali del testo: frasi vere, niente elenchi di parole chiave, niente superlativi, niente em dash. L'`h1` resta il nome del prodotto: la categoria va nel title, nella description e nell'hero.
- `<meta name="robots" content="index, follow">` e `<link rel="canonical">` assoluto, con lo slash finale, **uguale** alla `<loc>` della sitemap.
- Open Graph (`og:type`, `og:locale` `it_IT`, `og:site_name` «Golden Hour AI», `og:title`, `og:description`, `og:url` uguale al canonical, `og:image` con larghezza, altezza e alt) e `twitter:card` `summary_large_image`.
- Un blocco JSON-LD nell'`<head>`: `Organization` e `WebSite` sulla main, `SoftwareApplication` sulle pagine prodotto, `Service` su `/workshop/`, `BreadcrumbList` sulle sotto-pagine. Gli `@id` sono stabili (`https://goldenhourai.it/#organization`). **Niente `offers`, prezzi, `aggregateRating` o `review`**: sono numeri e testimonianze, e le regole del sito li vietano finché non sono veri. L'indirizzo è solo comune, provincia e paese (Castelnuovo Berardenga, SI, IT): il titolare è una persona fisica, la via non va amplificata.
- La voce in `html/sitemap.xml`.
- Immagini con `width`, `height` e un `alt` che descrive; `loading="lazy"` sotto la prima schermata. Un solo `h1` e nessun salto di livello (i titoli delle colonne del footer sono `h3` con l'aspetto di etichette).

Le pagine degli annunci (`/luce-landing/`) sono `noindex, follow` e restano fuori dalla sitemap: sono campagne a tempo e farebbero concorrenza alla pagina del prodotto.

### Immagini Open Graph

`./scripts/make-og.sh` rigenera `html/assets/og/<pagina>.jpg` da `scripts/og/template.html`: logo, occhiello, nome del prodotto in Playfair Display e una riga, con la palette della pagina (oro per la main, verde per le sotto-landing, i colori del video per Luce). I testi stanno nella tabella in fondo allo script; i font sono quelli self-hosted, caricati con un percorso relativo. Usa chromium (snap) e ffmpeg; lo screenshot passa da `scripts/og/.render/`, non da `/tmp`, che chromium snap non vede.

nginx serve i media come `immutable`: **se un'immagine cambia, cambia anche il nome del file** (es. `aurora-2.jpg`) e l'`og:image` della pagina.

### Redirect

- **`index.html`**: `/index.html`, `/aurora/index.html?x=1` e simili rispondono 301 verso la cartella, con la query string. La regola è un `if ($request_uri ~ …)` a livello di `server`, prima dei `location`. **Non** trasformarla in un `location ~ index\.html$`: la direttiva `index` fa un redirect *interno* a `/x/index.html`, e quel `location` rimanderebbe all'infinito. `$request_uri` resta l'URL chiesto dal browser.
- **`www`**: il router Traefik `goldenhourai-www` in `docker-compose.yml` risponde 301 da `www.goldenhourai.it/…` a `goldenhourai.it/…`. **Serve il record DNS `www` su Cloudflare prima del deploy**: senza, Let's Encrypt non emette il certificato per `www`.

### Da fare a mano (fuori dal repo)

Search Console e Bing Webmaster Tools (verifica del dominio, invio della sitemap), Rich Results Test dopo ogni modifica ai dati strutturati, scheda Google Business. Nessun analytics: violerebbe la regola delle zero terze parti al caricamento.

## Email

Le email vivono in `html/assets/config.js`, non nell'HTML (vedi Rule 4).

- Aurora: `aurora@goldenhourai.it` (chiave `emailAurora`) · ex `sostituzioni@goldenhourai.it`
- Atelier: `atelier@goldenhourai.it` (chiave `emailAtelier`)
- Generale: `info@goldenhourai.it` (chiave `emailMain`)

Il vecchio indirizzo `sostituzioni@` va tenuto come alias verso `aurora@`: è pubblicato da mesi sul sito e nei contatti già presi.

Cezànne, OnOff e Workshop non hanno una casella propria: anche nella sezione contatti in pagina usano `emailMain` (`info@`). Non pubblicare indirizzi che non ricevono posta.

**Dove va quale indirizzo:** nel **footer** di ogni pagina va sempre `emailMain` (`info@`), identico ovunque. Le email di prodotto (`aurora@`, `atelier@`) stanno solo nella **sezione contatti in pagina** della rispettiva sotto-landing, dove sono il canale dedicato a quel prodotto.

## Footer

Il footer è **identico su tutte le pagine** per contenuto: stesse voci, stessi link, stessa riga in basso. Il markup differisce (la main landing ha CSS e i18n propri, le sotto-landing usano `shared.css`), il contenuto no. Toccando il footer di una pagina, allinea tutte le altre: `html/index.html` (markup e stringhe i18n IT/EN), `html/aurora/`, `html/atelier/`, `html/luce/`, `html/cezanne/`, `html/onoff/`, `html/workshop/` e `template.html`. `html/luce-landing/` ha un footer suo, di Simone: non va allineato. Le due pagine legali sotto `/luce/` hanno solo la riga in basso, come `/privacy/`: quelle non contano.

Luce è nella colonna Prodotti come gli altri, senza etichetta: fino al 2026-10-23 la voce era «GoldenHour OS · Piattaforma». Sulla main landing le schede sono cinque, in quest'ordine: Cezànne, Aurora, OnOff, Atelier, Luce (con l'etichetta «Assistente AI»).

Contenuto canonico, in quest'ordine di colonne:
1. **Brand**: logo, payoff, descrizione
2. **Community** (SAINET, link a `sainetUrl`) e sotto **Navigazione** (Metodo, Prodotti, Prenota una call)
3. **Prodotti**: Cezànne · Assistente clienti, Aurora · Education, OnOff · Education, Atelier · Luxury & Retail, Luce, Workshop (tutti link)
4. **Contatti**: sede legale + `info@goldenhourai.it`

Workshop sta fra i **prodotti**, non in Community: è una linea di attività di GoldenHour, non un'iniziativa esterna a cui si partecipa. Dal 2026-12-04 è un link `<a href="/workshop/" data-config="workshops">` verso la sua pagina; ci porta anche il link «Scopri i workshop» nel passo 01 del Metodo sulla main landing.

Fino al 21 settembre 2026 `nginx.conf` aveva `try_files $uri $uri/ /index.html` piu' `error_page 404 /index.html`: **qualsiasi URL inesistente serviva la main landing con status 200**. Ha tenuto nascosto per settimane il fatto che `/gos/` (oggi `/luce/`) non fosse deployato — l'URL rispondeva 200, solo con la pagina sbagliata. Ora i `try_files` finiscono in `=404` e `error_page` serve `html/404.html`, quindi un link rotto si vede. Resta comunque preferibile non pubblicare link verso pagine che non esistono ancora.
- Riga in basso: `© 2026 Golden Hour AI · Simone Mattera · P.IVA 01556970521` / EN `… · VAT 01556970521`, e un link a `/privacy/`

La riga legale dice solo **Privacy**. Diceva "Privacy · Cookie · Termini" come testo non cliccabile: tre parole che sembravano un footer legale e non portavano da nessuna parte. I Termini non servono (non si vende nulla online, non ci sono account né contenuti utente) e non c'è una cookie policy perché il sito non usa cookie.

**La riga legale e' un obbligo di legge** (art. 7 D.lgs. 70/2003), non una nota di stile: identifica chi fornisce il servizio. Va tenuta allineata in tutte le occorrenze (dal 2026-12-04 le pagine sono di più: `grep -rn 01556970521 html template.html` le trova tutte), comprese le due stringhe i18n IT/EN in `html/index.html` e `template.html`. L'indirizzo completo sta nelle informative, non nel footer. Mai un numero segnaposto tipo `IT00000000000`: sarebbe un dato legale falso pubblicato.

Il blocco `applyConfig` è **lo stesso identico codice** in tutte le pagine (`index`, `aurora`, `atelier`, `cezanne`, `onoff`, `workshop`, `privacy`, `template`, `luce` e le sue due pagine legali; la 404 ne ha una versione ridotta): è generico sulle chiavi, quindi va copiato senza adattarlo. Salta gli URL a `'#'`, che sono segnaposto di link non ancora decisi. Usa `data-config`, mai `id`.

## Terze parti: la regola è zero al caricamento

Aprendo una pagina, il browser **non deve contattare nessun host oltre al nostro**. È la ragione per cui non serve un banner cookie, e va mantenuta.

- **Font self-hosted** in `html/assets/fonts/`, dichiarati in `html/assets/fonts.css`. Non reintrodurre `fonts.googleapis.com`: ogni visita trasmetteva l'IP a Google. Per cambiare famiglie o pesi si modifica `CSS_URL` in `scripts/fetch-fonts.py` e lo si riesegue (`python3 scripts/fetch-fonts.py html/assets`), poi `./stamp-assets.sh`. **Attenzione:** Google aggiorna i file a monte (il 2026-10-26 i woff2 di Source Serif 4 erano diversi da quelli committati). Rieseguendo lo script dentro `html/assets` si sovrascrivono font serviti come `immutable` con lo stesso nome, e browser e Cloudflare tengono la versione vecchia. Per aggiungere una famiglia conviene generare in una cartella a parte e copiare solo i file e i blocchi `@font-face` nuovi, come si è fatto per Archivo e Instrument Serif.
- **Il modulo di `/luce-landing/` contatta Google solo all'invio**, non al caricamento: la richiesta a `script.google.com` parte quando si preme «Prenota una demo». La regola resta rispettata, e la privacy lo dichiara nella sezione `#candidature`.
- **Calendly a due clic.** Il widget non è nel markup: c'è un segnaposto `.cal-consent` che spiega cosa comporta caricarlo, e solo al clic il JS inietta `widget.js` e l'iframe. I cookie di Calendly non si possono negare dall'esterno (same-origin policy: `sandbox` senza `allow-same-origin` li bloccherebbe ma romperebbe il widget), quindi l'unica leva reale è non caricarlo finché non lo si chiede. `hide_gdpr_banner=1` resta perché l'informativa la dà il segnaposto, prima della richiesta invece che dopo.

Verifica dopo ogni modifica, sulla pagina aperta nel browser:

```js
[...new Set(performance.getEntriesByType('resource').map(r => new URL(r.name).host))]
```

Deve contenere solo il proprio host. Se compare altro, o è tornata una dipendenza esterna o ne è stata aggiunta una nuova, e la pagina privacy non è più accurata.

Nota per chi misura stili nel browser: `.btn` ha una `transition` su `background` e `color`. Se si legge `getComputedStyle` subito dopo aver cambiato `data-theme`, o se la pagina non sta compositando, si ottiene il valore di partenza e sembra che il dark mode non funzioni. Azzerare le transizioni prima di misurare.

## Pagine legali

Ce ne sono tre, e coprono due cose diverse. Non vanno confuse.

`html/privacy/` riguarda **il sito**: cosa succede aprendo goldenhourai.it e scrivendo a un nostro indirizzo. Descrive cosa fa davvero il sito, quindi **va riletta ogni volta che si tocca una terza parte o si aggiunge una raccolta di dati** (un form, un analytics, un embed): se il codice cambia e la pagina no, la pagina diventa una dichiarazione falsa.

`html/luce/privacy/` e `html/luce/termini/` riguardano **il prodotto** Luce (fino al 2026-10-23 «GoldenHour OS», a `/gos/`), cioè i dati delle aziende clienti che passano dentro al sistema. Il footer del sito continua a linkare solo `/privacy/`: quelle due sono documenti contrattuali del prodotto, non informative di navigazione, e si raggiungono da `/luce/`. Nel rebranding è cambiato solo il nome del prodotto, il resto del testo no.

Nota storica: questo file diceva che i Termini non servivano, "non si vende nulla online, non ci sono account né contenuti utente". Era vero del sito e resta vero del sito. Non è più vero del prodotto, che ha clienti, credenziali di terzi collegate e output su cui qualcuno prende decisioni.

Le tre pagine sono complete e riviste da un legale (21 settembre 2026). I riquadri `.nota-bozza` che elencavano i punti aperti sono stati rimossi; lo stile resta in `luce/legal.css` per riusarlo se una pagina futura nasce come bozza. La regola che li giustificava vale ancora: **una pagina legale pubblicata con dentro un segnaposto e' peggio di una pagina assente**, quindi se si aggiunge una sezione incompleta si rimette il riquadro invece di pubblicarla monca.

Eccezione da chiudere: la sezione `#candidature` di `/privacy/` (e i ritocchi a «Cosa raccoglie il sito da solo» e «Dove vanno i dati») è stata aggiunta il 2026-10-26 da una bozza preparata con l'AI da Simone, ed è completa ma **non ancora rivista da un legale**.

Il titolare e' **Simone Mattera**, persona fisica con P.IVA: «Golden Hour AI» e' solo il marchio, non una ditta registrata. Quando nascera' la societa', i dati legali vanno cambiati in tutti i footer (stesso `grep`) piu' le due informative, e i contratti gia' firmati non passano da soli al nuovo soggetto.

Le due pagine del prodotto caricano `shared.css`, poi `privacy/styles.css` (gli stili del testo lungo, riusati) e infine `luce/legal.css`, che aggiunge solo liste, tabelle e il riquadro di bozza. Toccando `privacy/styles.css` si toccano anche loro.

`/luce/` ha un `location` proprio in `nginx.conf` (con `/luce` → `/luce/` che tiene la query string), come `/aurora/`. `/privacy/` invece non ne ha bisogno: `location /` fa `try_files $uri $uri/`. Ricorda che cambiare `nginx.conf` costringe a `docker compose up -d --force-recreate` per via del bind mount su file singolo (vedi sopra).

## Color hierarchy

### Rule 1 — Colore primario per pagina
- **Main landing** (`html/index.html`): **oro** come accento primario (`--gold: #D4A23B`). CTA, pulsanti, focus ring usano oro.
- **Sub-landing** (`html/aurora/`, `html/atelier/`, `html/luce/` e future pagine prodotto): **verde** come accento primario (`--green: #186628` in `shared.css`). In dark mode, `shared.css` inverte automaticamente a `--gold-soft` tramite `[data-theme="dark"] { --primary: var(--gold-soft) }`.

### Rule 2 — CTA verso sotto-landing usano il verde
I CTA sulla main landing che **linkano a una sotto-landing** devono usare verde, non oro. In `html/index.html`, aggiungere la classe `btn-to-product` insieme a `btn-gold` per attivare l'override verde. Non usare oro per CTA verso prodotti esterni.

### Rule 3 — Dark mode
Tutte le pagine supportano dark/light tramite attributo `data-theme` su `<html>`. Il theme toggle (`#themeToggle`) è presente in tutti i navbar e salva la preferenza in `localStorage` sotto la chiave `'gh-theme'` (condivisa tra le pagine per coerenza). La main landing usa i propri token (`--cream`, `--ink`, ecc.); le sotto-landing usano i token di `shared.css` (`--bg`, `--text`, ecc.).

### Rule 4 — Configurazione centralizzata
Tutti i link, email e URL esterni vivono in `html/assets/config.js` (`window.SITE_CONFIG`). Non hardcodare email, URL Calendly, link LinkedIn o path di sotto-landing direttamente nell'HTML. Aggiungere `data-config="<chiave>"` agli elementi e popolarli via `applyConfig()` in ogni pagina.

### Rule 5 — Nuove sotto-landing
1. Partire da `template.html` (o da una delle pagine più recenti, `html/cezanne/` o `html/workshop/`, che hanno già footer e Calendly a due clic), che sta nella radice del repo e **non** dentro `html/`: e' uno scheletro di sviluppo con segnaposto al posto dei dati legali, quindi non deve essere servito. `html/` contiene solo cio' che e' pubblico.
2. Caricare `shared.css` e `/assets/config.js`.
3. Usare `--primary: var(--green)` (default in `shared.css`) come accento primario della pagina.
4. Aggiungere voce corrispondente in `SITE_CONFIG` per URL e email del prodotto.
5. Aggiungere CTA verde con classe `btn-gold btn-to-product` sulla main landing.
