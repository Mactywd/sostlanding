# Il sito con tutti i prodotti GoldenHour

_Piano scritto nella fase giorno del 2026-12-04, con Mattia. Voce di `next-steps.md`:
«Aggiornare il sito con tutti i prodotti GoldenHour»._

## Obiettivo

Il sito deve mostrare tutto ciò che GoldenHour propone oggi, e niente di più:

- **Cezànne** cambia mestiere: era un concierge per l'hospitality, ora è l'agente che
  risponde alle domande dei visitatori del sito di un'azienda e qualifica i contatti.
  Gli serve una sotto-landing.
- **Aurora** non fa più solo le sostituzioni: ha anche Classi Prime e il Generatore
  d'orario. Vanno raccontati su `/aurora/` e sulla scheda della main landing.
- **Didattica AI** (animazioni interattive di matematica) è un prodotto nuovo per scuole
  e docenti, con una sotto-landing.
- **Workshop** diventa una pagina (`/workshop/`), con il link nel footer al posto del
  testo semplice.
- La main landing perde i numeri e le citazioni che non sono veri.

Tutto su un solo branch, `night/prodotti-sito`, perché quasi ogni task tocca gli stessi
file (`html/index.html`, i footer, `config.js`, `sitemap.xml`): branch paralleli
andrebbero in conflitto.

## Decisioni prese (non rimetterle in discussione)

| Tema | Decisione | Perché |
|---|---|---|
| Prodotti sul sito | Cezànne, Aurora (sostituzioni + Classi Prime + Orario), Atelier, Luce, Didattica AI, Workshop | Scelti da Mattia. **Esclusi**: Contrade, Domani ti interrogo, Speed to Lead, il tool turni, i video UGC, il Palio in VR e le demo verticali AIOS (sono idee, commesse o materiale interno) |
| Forma | Ogni prodotto nuovo ha una scheda sulla main landing **e** una sotto-landing (Rule 5) | Scelta di Mattia |
| Cezànne: nome | Per ora resta **Cezànne**. Il nome definitivo arriverà più avanti, e il cambio sarà un'altra voce | Mattia non ha ancora il nome |
| Cezànne: pubblico | **Qualsiasi azienda** che riceve richieste dal sito. Etichetta del settore: **«Assistente clienti»** (scheda e footer, al posto di «Hospitality») | Scelta di Mattia |
| Cezànne: caso cliente | Il primo cliente (13protein) **non si nomina**: niente nome, logo, link o contenuti suoi. Si può dire al massimo «un produttore europeo di integratori per conto terzi», e non serve dirlo | Scelta di Mattia |
| Aurora | Sostituzioni, Classi Prime e Generatore d'orario si presentano **tutti come disponibili**, allo stesso livello | Mattia: sono tutti in uso |
| Didattica AI | Per **scuole e docenti**. Nome «Didattica AI». **Nessuna demo pubblica**: la pagina mostra immagini prese dall'app vera, servite da noi | Scelta di Mattia |
| Workshop | Formato **su misura**: durata, argomenti e pubblico si adattano a ciò che chiede l'azienda. La pagina descrive *cosa* si sceglie, non un formato fisso | Mattia: «per durata, argomento, ci adattiamo» |
| Workshop: cosa citare | Si possono citare l'**evento del 1 ottobre 2026** e la **finanziabilità con Fondimpresa** o altri fondi interprofessionali. **Nessun prezzo** | Autorizzati da Mattia; il prezzo no |
| Numeri da togliere | Le metriche di Cezànne («3h → 10min», «+15%»), la **citazione** di Atelier (Note del Chianti) e la metrica Atelier **«3 formati»** | Non veri. «3 formati» mostra anche un listino, che le regole vietano |
| Numeri da tenere | Metriche e citazione di Aurora (Sergio Valentini, Liceo Galilei), metrica Atelier «5 min» | Mattia: sono reali |
| Percorsi | `/cezanne/`, `/didattica/`, `/workshop/` (slash finale, senza accenti), ognuno con `location = /x { return 301 /x/$is_args$args; }` come `/luce-landing` | Gli URL della sitemap devono rispondere 200, mai 301 |
| Email | Le pagine nuove usano `emailMain` (`info@`) anche nella sezione contatti: non esistono caselle `cezanne@`, `didattica@` o `workshop@` | Non pubblicare indirizzi che non ricevono posta |
| Notte | **Merge in master e push autorizzati, deploy no**: il deploy su gn1 lo fa Mattia | Scelta di Mattia |

## Materiale di partenza

Prima di scrivere il copy, leggi le fonti. Sono gli unici fatti ammessi: **se una cosa
non sta qui, non va sulla pagina.**

- **Cezànne**: `~/coding/ais/goldenhour/13protein`, in sola lettura (CLAUDE.md, README,
  `content/`, `src/`). Prendi le *capacità* generiche: la chat sul sito e la bolla da
  incorporare, le risposte solo da contenuti approvati dall'azienda, i divieti
  configurabili, le domande di qualificazione configurabili, il riepilogo del lead, il
  pannello admin. Non prendere i contenuti del cliente, cioè prodotti, numeri, FAQ e
  nomi.
- **Aurora**: `~/coding/scuola/aurora`, in sola lettura.
  - `README.md` (sezione Features) e `docs/architecture/classi-prime.md` per Classi Prime.
  - `backend/orario/CLAUDE.md` e `docs/orario/` per il generatore.
  - Le schermate da replicare stanno in `frontend/src/components/ClassiPrime/` e
    `frontend/src/components/Orario/`.
- **Didattica AI**: `~/coding/scuola/didatticaai`, in sola lettura (CLAUDE.md,
  `docs/roadmap-animazioni.md`, `src/demos/` per l'elenco degli argomenti). Descrivi
  solo ciò che è nel `master` e gira davvero: percorsi a tappe con narrazione, formule,
  controlli e scena 3D manipolabile. Generatore, tutor e voce entrano **solo se** il loro
  CLAUDE.md o i loro doc li danno per funzionanti nel deploy. Nel dubbio restano fuori, e
  lo scrivi nel report.
- **Workshop** (dal Drive condiviso «GOLDEN HOUR AI», letto il 2026-12-04):
  - È il passo 01 «Education» del Metodo: in azienda, con la dirigenza e lo staff, per
    togliere diffidenza prima di investire.
  - Gli argomenti già proposti sono: cos'è l'AI e come adottarla in azienda, GDPR e AI
    Act, demo dal vivo su casi del settore del cliente (preventivi, onboarding, screening
    dei CV), la sicurezza e quanta autonomia dare all'AI.
  - La durata va da 2 ore a mezza giornata, in sede o da remoto, con un report scritto
    dopo l'incontro.
  - Si può finanziare con Fondimpresa o altri fondi interprofessionali.
  - Edizione tenuta: **«AI per Manager»**, 1 ottobre 2026, Palazzo Sansedoni, Siena,
    organizzata da SAINET in collaborazione con SAIHUB, per manager e titolari di PMI.
    **Non** nominare la Fondazione MPS (sul Drive non è confermata), il numero dei
    partecipanti né i numeri della testimonianza di quella sera (sono dichiarazioni
    dell'ospite).

## Task

Ogni task finisce con un commit sul branch. Prima di ogni commit che tocca un `.css`
esegui `./stamp-assets.sh`.

### 1. Branch

`git switch -c night/prodotti-sito master`. Il worktree va bene, ma `html/` non ha
dipendenze, quindi basta il branch. Marca la voce `in corso` in `next-steps.md`.

### 2. Main landing: via i numeri non veri

File: `html/index.html`, markup e **entrambe** le tabelle i18n (IT ed EN).

- Atelier: togli la metrica «3 formati» (`products.p3.m2`) e la `.case-quote` con le
  chiavi `products.p3.quote` e `products.p3.who`. Resta la metrica «5 min»: se una
  `.metric-row` con una metrica sola si vede male, sistemala con il CSS della pagina,
  senza inventare una seconda metrica.
- Cezànne: togli la `.metric-row` (chiavi `products.p1.m1` e `products.p1.m2`).
- Togli dalle due tabelle i18n le chiavi rimaste senza elemento.

Commit: «Main landing: via le metriche di Cezànne e la citazione di Atelier».

### 3. Cezànne: scheda e sotto-landing

- **Scheda** su `html/index.html` (resta la prima della sezione Prodotti):
  - etichetta «Assistente clienti» (EN «Customer assistant»);
  - lede nuova, dalle fonti;
  - specchietto `.pv` nuovo: una chat sul sito di un'azienda generica, con una domanda,
    una risposta e una domanda di qualificazione;
  - CTA verde «Scopri Cezànne» (`btn-gold btn-to-product`, `data-config="cezanne"`).

  Come gli altri `.pv`, lo specchietto resta in italiano e non prende `data-i18n`. Niente
  brand reale e niente settore riconoscibile del cliente.
- **Sotto-landing** `html/cezanne/index.html` e `styles.css`, da `template.html` (Rule 5).
  Struttura comune: hero, cosa fa, come funziona, sezione specifica e contatti. La sezione
  specifica è «Cosa si configura»: i contenuti ammessi, i divieti, le domande di
  qualificazione e dove arriva il riepilogo. Si dice *cosa* si configura, mai una
  configurazione.
- **`config.js`**: aggiungi `urlCezanne: '/cezanne/'`.

Commit: «Cezànne: l'assistente clienti, con la sua pagina».

### 4. Aurora: Classi Prime e Generatore d'orario

- **`html/aurora/index.html`**:
  - hero, `<title>` e meta description passano dalle sole sostituzioni al gestionale con
    tre moduli;
  - una sezione per Classi Prime e una per il Generatore d'orario, ognuna con uno
    specchietto `.pv` che replica una schermata vera dell'app (dai componenti citati
    sopra);
  - la sezione «Non esiste una regola valida per tutte le scuole» resta, e vale anche per
    i nuovi moduli: vincoli e criteri si configurano scuola per scuola.

  Vale la regola su «sostituzioni» come nome comune (CLAUDE.md).
- **Scheda Aurora** su `html/index.html`: la lede cita i tre moduli. Metriche e citazione
  restano.

Commit: «Aurora: Classi Prime e Generatore d'orario».

### 5. Didattica AI: scheda e sotto-landing

- **Immagini dall'app vera.** Servi la build già presente con
  `python3 -m http.server 8790 -d ~/coding/scuola/didatticaai/dist`, in background: non
  eseguire build e non scrivere niente nell'altro repo. Poi cattura 2-3 schermate con
  `chromium-browser --headless --use-gl=swiftshader --enable-unsafe-swiftshader --window-size=1280,800 --screenshot=<file> <url>`,
  aggiungendo `--virtual-time-budget=8000` perché la scena 3D si disegni.
  - Salvale in `html/didattica/assets/` con nomi descrittivi, in JPEG (con `ffmpeg`, se
    serve ridurle) sotto i 300 KB l'una.
  - Se la build manca, è vecchia o le schermate escono vuote (WebGL), fai uno specchietto
    `.pv` in HTML/CSS che illustra una tappa (narrazione, formula, controlli), senza
    immagini, e scrivilo nel report.
- **Sotto-landing** `html/didattica/index.html` e `styles.css`, da `template.html`, per
  scuole e docenti. La sezione specifica è «Gli argomenti»: l'elenco delle animazioni,
  preso da `src/demos/` e dai titoli veri.
- **Scheda** su `html/index.html`: va subito dopo Aurora, settore «Education», con CTA
  verde «Scopri Didattica AI» (`data-config="didattica"`) e senza metriche.
- **`config.js`**: aggiungi `urlDidattica: '/didattica/'`.

Commit: «Didattica AI: la scheda e la sua pagina».

### 6. Workshop: la pagina

- **Pagina** `html/workshop/index.html` e `styles.css`, da `template.html`.
  - Cosa sono: workshop sull'AI in azienda, per la dirigenza e lo staff.
  - Cosa si sceglie insieme: durata (da 2 ore a mezza giornata), in sede o da remoto,
    argomenti, chi partecipa, casi del proprio settore.
  - Argomenti possibili: quelli elencati nel Materiale di partenza.
  - Cosa resta dopo: il report scritto.
  - Finanziabile con Fondimpresa o altri fondi interprofessionali.
  - Un'edizione: «AI per Manager», 1 ottobre 2026, Siena, con SAINET e SAIHUB.
  - Contatti, con il pulsante «Prenota una call» (`calendarUrl`, già usato altrove).
    Calendly deve restare a due clic, come su `/luce/`, oppure va solo linkato: mai
    caricato all'apertura della pagina.
- **`config.js`**: `workshopsUrl` diventa `'/workshop/'` e il commento sopra va tolto.
- **Main landing**:
  - nel passo 01 del Metodo, il punto «Mezza giornata, in presenza» (IT/EN) diventa uno
    che dice la durata su misura;
  - nella scheda del passo 01 aggiungi un link «Scopri i workshop» verso `/workshop/`.

Commit: «Workshop: la pagina, e il link dal Metodo».

### 7. Footer, applyConfig, nginx, sitemap e stamp

- **Footer.** La colonna Prodotti diventa, in quest'ordine: Cezànne · Assistente clienti
  (link `cezanne`), Aurora · Education, Didattica AI · Education (link `didattica`),
  Atelier · Luxury & Retail, Luce, Workshop. Workshop ora è un link
  `<a href="/workshop/" data-config="workshops">` e il commento che spiegava il testo
  semplice va tolto.
  - Va applicato **identico** in `html/index.html` (markup e i18n IT/EN), `html/aurora/`,
    `html/atelier/`, `html/luce/`, `template.html` e nelle tre pagine nuove.
  - Le pagine legali e la 404 hanno solo la riga in basso: non toccarle, salvo
    `applyConfig`.
  - `html/luce-landing/` ha un footer suo, di Simone: non toccarlo.
- **`applyConfig`.** Aggiungi `cezanne: 'urlCezanne', didattica: 'urlDidattica'` alla
  mappa `links`, in modo identico in tutte le pagine che hanno il blocco: index, aurora,
  atelier, privacy, template, luce e le sue due pagine legali, più le tre pagine nuove.
  La 404 ne ha una versione ridotta: lì aggiungi solo le due chiavi, e solo se la 404
  elenca i prodotti.
- **`nginx.conf`**: tre `location = /cezanne`, `/didattica` e `/workshop` con
  `return 301 /x/$is_args$args;`, accanto a quello di `/luce-landing`. Le pagine le serve
  `location /`.
- **`sitemap.xml`**: aggiungi `/cezanne/`, `/didattica/` e `/workshop/` con `lastmod` del
  giorno, e aggiorna `lastmod` di `/` e `/aurora/` (di `/atelier/` solo se la pagina è
  cambiata).
- **`stamp-assets.sh`**: aggiungi le tre pagine nuove, sul modello di aurora e atelier,
  poi eseguilo.

Commit: «Footer, config, nginx e sitemap per le pagine nuove».

### 8. CLAUDE.md

Aggiorna quello che il lavoro ha reso falso:

- Overview e File structure: tre pagine nuove.
- Sitemap: dieci URL invece di sette.
- Footer: elenco delle pagine da allineare, colonna Prodotti, Workshop ora è un link.
- Key content alignment: la citazione di Aurora è reale e autorizzata (Mattia,
  2026-12-04), non più un segnaposto.
- Cezànne: un paragrafo breve. È l'assistente clienti, il primo cliente non si nomina e
  il nome cambierà.
- Le regole sui numeri: la scheda di Cezànne non ha metriche per lo stesso motivo di
  quella di Luce.

Commit: «CLAUDE.md: Cezànne, Didattica AI, Workshop e Aurora con tre moduli».

### 9. Verifica, merge e push

Esegui i comandi di verifica qui sotto. Se passano:

```bash
git switch master && git pull --ff-only origin master
git merge --no-ff night/prodotti-sito
git push origin master
```

Poi marca la voce `fatto` con «unito e pushato, deploy da fare» e scrivi il report.
**Niente deploy.** Il report deve ricordare a Mattia che `nginx.conf` è cambiato, quindi
sul server serve `docker compose up -d --force-recreate` (trappola 1 di CLAUDE.md).

## Criteri di accettazione

- Main landing: cinque schede prodotto (Cezànne, Aurora, Didattica AI, Atelier, Luce),
  tutte con la CTA verde verso la propria pagina.
  - Nessuna metrica su Cezànne. Nessuna citazione e nessun «3 formati» su Atelier.
  - Le stringhe IT/EN sono complete: cambiando lingua non resta nessuna chiave vuota.
- `/cezanne/`, `/didattica/`, `/workshop/` e `/aurora/` rispondono 200. `/cezanne`,
  `/didattica` e `/workshop` rispondono 301 verso la versione con lo slash, con la query
  string.
- I footer sono identici per contenuto in tutte le pagine elencate, e Workshop è un link.
- Nessuna pagina contatta host esterni al caricamento: la verifica con `performance`
  restituisce solo il nostro host. `/privacy/` non va toccata perché non cambia niente
  delle terze parti. Se cambiasse, fermati.
- Nessun em dash (`—`) nel testo visibile delle pagine toccate. Nessun titolo a due tempi
  in antitesi, nessuna chiusa a effetto, nessun numero o testimonianza oltre a quelli
  decisi qui.
- Dark mode, toggle IT/EN (dove c'è) e layout a 375 px funzionano su tutte le pagine
  nuove.

## Comandi di verifica

```bash
# Server locale con la config vera
docker run --rm -d --name gh-landing-test -p 8088:80 \
  -v "$PWD/html:/usr/share/nginx/html:ro" \
  -v "$PWD/nginx.conf:/etc/nginx/conf.d/default.conf:ro" nginx:alpine
docker exec gh-landing-test nginx -t

# Status: 200 per le pagine, 301 con query string per le versioni senza slash
for p in / /aurora/ /atelier/ /luce/ /cezanne/ /didattica/ /workshop/ /privacy/; do
  printf '%s ' "$p"; curl -s -o /dev/null -w '%{http_code}\n' "http://localhost:8088$p"; done
for p in /cezanne /didattica /workshop; do
  curl -s -o /dev/null -w "$p %{http_code} %{redirect_url}\n" "http://localhost:8088$p?utm_source=x"; done

# Ogni URL della sitemap risponde 200
grep -o '<loc>[^<]*' html/sitemap.xml | sed 's#<loc>https://goldenhourai.it#http://localhost:8088#' \
  | xargs -I{} curl -s -o /dev/null -w '{} %{http_code}\n' {}

# Niente em dash nel testo visibile (controlla a mano i risultati: nei commenti sono ammessi)
grep -n '—' html/index.html html/{aurora,cezanne,didattica,workshop}/index.html

# Le chiavi rimosse non restano in giro
grep -n -E 'products\.p1\.m[12]|products\.p3\.(quote|who|m2)' html/index.html   # deve essere vuoto

# Hash CSS aggiornati (rieseguito, non deve cambiare niente)
./stamp-assets.sh && git diff --stat

docker stop gh-landing-test
```

Nel Browser pane, su `http://localhost:8088`, per ogni pagina toccata:

- esegui
  `[...new Set(performance.getEntriesByType('resource').map(r => new URL(r.name).host))]`,
  che deve dare solo `localhost:8088`;
- prova dark e light, IT/EN sulla main landing e la larghezza mobile (preset `mobile`).
  Prima di leggere gli stili azzera le transizioni (vedi la nota su `.btn` in CLAUDE.md).

## Fuori scope

- Rinominare Cezànne (serve il nome da Mattia: è una voce a sé).
- Contrade e gli altri progetti esclusi qui sopra.
- `html/luce-landing/`, le pagine legali e `/privacy/`.
- Il deploy su gn1.
- Nuove caselle email, nuove terze parti, analytics, nuovi font. Le famiglie e i pesi
  esistenti bastano.
- Modificare gli altri repo (13protein, aurora, didatticaai): si leggono soltanto.

## Margine di autonomia

**La notte può decidere da sola:**

- il copy delle pagine, dentro le regole editoriali e i fatti delle fonti;
- l'ordine delle sezioni, gli esempi negli specchietti, i nomi dei file e delle classi
  CSS;
- quali animazioni fotografare e quali schermate di Aurora replicare;
- piccoli ritocchi CSS in `shared.css`, se servono alle pagine nuove (poi `stamp`).

**Deve fermarsi**, marcare la voce `bloccato` con la domanda e lasciare il lavoro sul
branch senza merge, se:

- un fatto necessario non sta nelle fonti (per esempio non si capisce se un modulo di
  Didattica AI è in produzione e la pagina senza quel modulo resterebbe vuota);
- serve una terza parte al caricamento o una modifica a `/privacy/`;
- i comandi di verifica falliscono e la causa non si sistema dentro lo scope;
- `git pull --ff-only` o il merge vanno in conflitto con lavoro altrui su master.

## Dipendenze

Nessuna. Il worktree `night/luce-landing` è stato rimosso il 2026-12-04, e master è
l'unica base.
