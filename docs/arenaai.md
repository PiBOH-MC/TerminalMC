# TerminalMC

## Versione
`0.1.0-alpha`

TerminalMC è un clone minimale di Minecraft 3D testuale, giocabile direttamente da terminale tramite rendering ASCII/ANSI TrueColor 24-bit.

Il progetto segue:

- Semantic Versioning
- Keep a Changelog

---

## Stack tecnico

- Linguaggio: Python 3
- Versione consigliata: Python `>= 3.10`
- Libreria TUI: `blessed`
- Terminale target: Alacritty
- Colore: ANSI TrueColor 24-bit
- Rendering: Raycasting voxel 3D su griglia discreta
- Input: tastiera in modalità raw/cbreak non bloccante
- Loop: asincrono con `asyncio`

---

## Istruzioni operative

### 1. Creazione ambiente virtuale

```bash
cd /percorso/del/progetto
python3 -m venv .venv
source .venv/bin/activate
```

### 2. Installazione dipendenze

```bash
pip install blessed
```

### 3. Avvio del gioco

Da Alacritty o da un terminale compatibile TrueColor:

```bash
python3 main.py
```

### 4. Controllo statico opzionale

```bash
pip install mypy
mypy main.py
```

### 5. Uscita dal gioco

Premere `ESC` oppure `CTRL+C`.

---

## Comandi di gioco

| Tasto | Azione |
|---|---|
| `W` | Avanti |
| `A` | Sinistra |
| `S` | Indietro |
| `D` | Destra |
| `Spazio` | Salto |
| `Freccia Sinistra` | Ruota visuale a sinistra |
| `Freccia Destra` | Ruota visuale a destra |
| `Freccia Su` | Alza visuale |
| `Freccia Giù` | Abbassa visuale |
| `1` | Seleziona Erba |
| `2` | Seleziona Terra |
| `3` | Seleziona Pietra |
| `4` | Seleziona Legno |
| `5` | Seleziona Foglie |
| `E` | Mining: rimuove il blocco mirato |
| `Q` | Building: piazza il blocco selezionato |
| `ESC` / `CTRL+C` | Esci |

---

## Stile di codice

- Architettura OOP.
- Game loop asincrono basato su `asyncio`.
- Tipizzazione statica con annotazioni compatibili con `mypy`.
- Commenti rigorosamente in italiano.
- Separazione logica tra configurazione, input, mondo voxel, giocatore/fisica, raycasting, rendering ANSI e ciclo applicativo.

---

## Vincoli prestazionali

- Target: 60 FPS stabili.
- Frame time target: `1 / 60` secondi.
- Rendering tramite double buffering logico:
  - il frame viene composto interamente in memoria;
  - il cursore viene riportato all'origine;
  - il buffer completo viene scritto in un'unica emissione ANSI per mitigare il flickering.
- Ottimizzato per Alacritty con TrueColor 24-bit.
- Nessuna dipendenza C pesante per la generazione procedurale.
- Rumore procedurale implementato in puro Python tramite composizione sinusoidale deterministica.

---

## Changelog

Il changelog completo è disponibile anche nel file separato `CHANGELOG.md` presente nel workspace.

Tutte le modifiche rilevanti del progetto sono documentate in questo file.

Il formato segue Keep a Changelog e il versionamento segue SemVer.

---

## [0.1.0-alpha] - 2026-07-16

### Added

#### Step 1 - Setup ambientale, game loop e HUD

- Inizializzazione terminale con `blessed`.
- Modalità fullscreen.
- Cursore nascosto.
- Input raw/cbreak non bloccante.
- Game loop asincrono reale.
- Calcolo Delta Time.
- Cap a 60 FPS.
- HUD in tempo reale con FPS, coordinate giocatore, blocco selezionato e mirino centrale.

#### Step 2 - Mondo e generazione procedurale voxel

- Rappresentazione del mondo tramite dizionario tridimensionale.
- Coordinate voxel intere `(x, y, z)`.
- Generazione terreno procedurale in puro Python.
- Funzione di rumore matematica stratificata tramite sinusoidi.
- Blocchi differenziati: Erba, Terra, Pietra, Legno, Foglie.
- Colori TrueColor 24-bit per ogni tipo di blocco.
- Alberi procedurali con tronco e chioma.

#### Step 3 - Motore rendering raycasting 3D e movimento telecamera

- Movimento in prima persona.
- Input reattivo: WASD, Spazio e frecce direzionali.
- Gravità basilare.
- Caduta e appoggio sul blocco solido più alto.
- Raycasting voxel 3D con un raggio per cella terminale.
- Shading TrueColor dinamico basato su distanza e orientamento.

#### Step 4 - Mining, building e hotbar

- Hotbar funzionante con tasti numerici `1`-`5`.
- Mining tramite tasto `E`.
- Building tramite tasto `Q`.
- Calcolo del blocco mirato tramite raggio centrale.
- Range massimo di interazione.
- Piazzamento sulla faccia libera del blocco mirato.

## [0.1.3-alpha] - 2026-07-16

### Added

- Interfaccia multilingua con inglese predefinito e italiano selezionabile.
- Menu principale aggiornato con cambio lingua.
- Creazione mondo con nome scelto dall'utente.
- Caricamento mondo tramite selettore dei salvataggi disponibili.
- Supporto mouse SGR ottimizzato per Alacritty:
  - click nel menu;
  - rotazione visuale tramite movimento/drag;
  - click sinistro per mining;
  - click destro per building.
- Avvio Windows tramite `alacritty.exe` nella root del progetto usando `TerminalMC.bat`.
- Documentazione `ALACRITTY.md`.

### Changed

- Rendering migliorato con illuminazione direzionale, fog e dithering Unicode.
- HUD aggiornato con controlli mouse.
