# Loghi leggeri

_Piano scritto nella fase giorno del 2026-12-11, con Mattia. Voce di `next-steps.md`:
«Loghi leggeri»._

## Obiettivo

Le pagine scaricano loghi enormi per mostrarli piccolissimi:

| File | Peso | Pixel | Mostrato a |
|---|---|---|---|
| `logo_with_tagline.png` (copia in ogni sotto-landing) | 1,4 MB | 2816×2816 | 120 px (hero) |
| `goldenhour-symbol.png` (copia in ogni sotto-landing) | 0,7 MB | 1122×1083 | 26 px (footer) |
| `html/assets/logo_tagline.png` (main) | 1,4 MB | 2816×2816 | 200 px (hero), 140 px su telefono |
| `html/assets/logo.png` (main) | 1,3 MB | 2816×2816 | 36 px (footer) e logo del JSON-LD |

Ogni sotto-landing scarica circa 2,1 MB di loghi; con file ridotti ne scarica circa 60 KB.
In più ogni sotto-landing ha la sua copia identica degli stessi file (stesso md5), quindi
passando da una pagina all'altra il browser li riscarica.

## Decisioni prese (non rimetterle in discussione)

| Tema | Decisione | Perché |
|---|---|---|
| Formato | **PNG**, non WebP | nginx dà la cache `immutable` solo alle estensioni del `location` dei media (`png`, `jpg`, …, niente `webp`): con WebP bisognerebbe cambiare `nginx.conf`, e quindi `--force-recreate` al deploy. Il guadagno vero è nelle dimensioni, non nel formato |
| Strumento | **Pillow** (già installato, `python3 -I`), ridimensionamento `LANCZOS`, `optimize=True`, canale alfa conservato | Niente dipendenze nuove. ffmpeg c'è ma Pillow è più semplice per i PNG con trasparenza |
| Dimensioni | Il doppio della misura più grande a cui si vede (schermi retina): vedi la tabella dei file nuovi | |
| Una copia sola | I file nuovi stanno **solo** in `html/assets/` e tutte le pagine li puntano con un percorso assoluto (`/assets/…`) | Il browser li scarica una volta per tutto il sito |
| Nomi nuovi | Ogni file nuovo ha un **nome nuovo** | La cache dei media è `immutable`: con lo stesso nome browser e Cloudflare terrebbero il file vecchio |
| File vecchi in `html/assets/` | `logo.png` e `logo_tagline.png` **restano** sul disco, non più usati dalle pagine | Possono essere linkati da fuori (profili, email, anteprime già salvate). Pesano solo se qualcuno li chiede |
| Copie nelle sotto-landing | `logo_with_tagline.png`, `goldenhour-symbol.png` e `goldenhour-logo.png` (quest'ultimo già inutilizzato) in `html/{aurora,atelier,cezanne,didattica,luce,workshop}/assets/` **si cancellano** con `git rm`, dopo aver verificato che nessun file del repo li punta più | Li usavano solo le nostre pagine, che sono servite `no-store` |
| Notte | **Merge in master, push e aggiornamento dello staging autorizzati; il deploy in produzione no** (lo fa Mattia) | Come nelle notti precedenti; lo staging (`staging.goldenhourai.it`, noindex) serve proprio a far vedere il risultato |

### File nuovi

| File nuovo | Dalla sorgente | Larghezza | Peso atteso | Usato da |
|---|---|---|---|---|
| `html/assets/logo-tagline-400.png` | `html/assets/logo_tagline.png` | 400 px | ~50 KB | hero della main (200 px) e delle sotto-landing (120 px), `template.html` |
| `html/assets/symbol-80.png` | `html/aurora/assets/goldenhour-symbol.png` | 80 px (alto ~77) | ~10 KB | footer delle sotto-landing (26 px), `template.html` |
| `html/assets/logo-96.png` | `html/assets/logo.png` | 96 px | ~5 KB | footer della main (36 px) |
| `html/assets/logo-512.png` | `html/assets/logo.png` | 512 px | ~65 KB | `"logo"` del JSON-LD `Organization` in `html/index.html` (Google chiede almeno 112 px) |

Se un peso esce molto più alto di quello atteso (più del doppio), fermati e scrivilo nel
report invece di cambiare formato o strumento.

## Task

Branch `night/loghi-leggeri` da `master` aggiornato.

1. **Genera i file nuovi** con uno script Python in `scripts/make-logos.py` (versionato,
   così si può rifare): legge le sorgenti, scrive i quattro file della tabella. Eseguilo
   con `python3 -I scripts/make-logos.py`. Controlla dimensioni e pesi
   (`python3 -I -c "from PIL import Image; …"` e `ls -l`).
2. **Main landing** (`html/index.html`): hero `assets/logo_tagline.png` →
   `/assets/logo-tagline-400.png`; footer `assets/logo.png` → `/assets/logo-96.png`;
   JSON-LD `"logo": "https://goldenhourai.it/assets/logo.png"` →
   `https://goldenhourai.it/assets/logo-512.png`. `width`, `height` e `alt` restano quelli
   di adesso.
3. **Sotto-landing** (`aurora`, `atelier`, `cezanne`, `didattica`, `luce`, `workshop`):
   `assets/logo_with_tagline.png` → `/assets/logo-tagline-400.png`,
   `assets/goldenhour-symbol.png` → `/assets/symbol-80.png`. Attributi invariati.
   `/luce/` non ha il logo con payoff nell'hero: tocca solo quello che c'è.
4. **`template.html`**: stessi cambi delle sotto-landing (ha anche un riferimento al
   simbolo nell'header, riga ~68).
5. **Cerca altri riferimenti** prima di cancellare:
   `grep -rnE 'logo_with_tagline|goldenhour-symbol|goldenhour-logo|logo_tagline\.png|assets/logo\.png' html template.html scripts CLAUDE.md`
   (anche nei CSS, per eventuali `url(...)`). Tutti quelli nelle pagine vanno sostituiti;
   in `CLAUDE.md` aggiorna la «File structure» (via le righe dei loghi per sotto-landing,
   aggiungi i file nuovi e `scripts/make-logos.py`).
6. **Cancella le copie** nelle sotto-landing con `git rm`. Le cartelle `assets/` che
   restano vuote spariscono da sole (git non tiene cartelle vuote).
7. **Non serve `./stamp-assets.sh`**: non cambia nessun CSS. Se per qualche motivo ne
   cambi uno, eseguilo.
8. Merge in `master` con `--no-ff`, push, aggiornamento dello staging:
   `ssh gn1 'cd /home/gh/sites/ghlanding-staging && git pull --ff-only origin master && docker compose -f docker-compose.staging.yml up -d --force-recreate'`.
9. Backlog e report (`docs/night-reports/<data>.md`, formato della skill).

## Criteri di accettazione

- Nessun file del repo (fuori da `.git`) punta più ai file cancellati, e nessuna pagina
  punta a `logo.png` o `logo_tagline.png`.
- Su ognuna delle pagine `/`, `/aurora/`, `/atelier/`, `/luce/`, `/cezanne/`,
  `/didattica/`, `/workshop/`: nessuna immagine rotta, loghi nitidi e grandi come prima
  (confronto a occhio con la produzione o con `master` prima del branch), in tema chiaro e
  scuro, a 1280 px e a 375 px.
- Somma dei PNG scaricati al caricamento di una sotto-landing sotto i 100 KB.
- Host contattati al caricamento: solo il nostro (regola «zero terze parti»).
- `nginx -t` ok (non cambia, ma il controllo costa poco).

## Comandi di verifica

```bash
# riferimenti rimasti (deve uscire vuoto)
grep -rnE 'logo_with_tagline|goldenhour-symbol|goldenhour-logo|logo_tagline\.png|assets/logo\.png' html template.html

# servire in locale come la produzione
docker run --rm -d --name ghl-loghi -p 8089:80 \
  -v "$PWD/html:/usr/share/nginx/html:ro" -v "$PWD/nginx.conf:/etc/nginx/conf.d/default.conf:ro" nginx:alpine
docker exec ghl-loghi nginx -t
for p in / /aurora/ /atelier/ /luce/ /cezanne/ /didattica/ /workshop/; do
  curl -s http://localhost:8089$p | grep -oE '(src|"logo": )"[^"]*\.png"' | sort -u | while read -r l; do
    u=$(echo "$l" | grep -oE '/?[A-Za-z0-9_./:-]*\.png' | sed 's|https://goldenhourai.it||'); case $u in /*) ;; *) u="$p$u";; esac
    printf '%-12s %-35s %s\n' "$p" "$u" "$(curl -s -o /dev/null -w '%{http_code} %{size_download}' http://localhost:8089$u)"
  done
done
docker stop ghl-loghi
```

Nel browser, su ogni pagina:

```js
performance.getEntriesByType('resource').filter(r => /\.png/.test(r.name)).reduce((s, r) => s + r.transferSize, 0)
[...new Set(performance.getEntriesByType('resource').map(r => new URL(r.name).host))]
```

## Fuori scope

- Convertire in WebP o SVG, `srcset`, `<picture>`.
- Cambiare `nginx.conf`.
- Toccare `favicon.png`, `favicon.ico`, le immagini Open Graph (`html/assets/og/`), le
  schermate di Didattica AI, il poster e il video di Luce, `logo-email.png` e
  `luce-logo-email.png` (li usano le email dello script Apps Script).
- `html/luce-landing/` (pagina di Simone) se non usa questi file: controlla, e se li usa
  scrivilo nel report senza toccarla.
- Deploy in produzione.

## Margine di autonomia

- Libero: il codice di `scripts/make-logos.py`, l'ordine dei task, i messaggi di commit.
- Puoi scostarti dalle larghezze della tabella solo se un logo esce sgranato a occhio: in
  quel caso raddoppia la larghezza di quel file e scrivilo nel report.
- Fermati (voce `bloccato`, con la domanda) se: un logo nuovo ha colori o trasparenza
  diversi dall'originale; trovi riferimenti ai file vecchi fuori dal repo che non sai
  valutare; serve una dipendenza nuova.

## Dipendenze

Nessuna. Si può fare prima o dopo il deploy di `prodotti-sito` e SEO (già in `master`).
