# Changelog

Tutte le modifiche rilevanti di TerminalMC sono documentate in questo file.

Il formato segue [Keep a Changelog](https://keepachangelog.com/it/1.1.0/) e il progetto segue [Semantic Versioning](https://semver.org/lang/it/).

## [Unreleased]

### Added

- File `CHANGELOG.md` separato per rendere il changelog immediatamente visibile nel workspace.
- File `requirements.txt` con dipendenza `blessed`.
- Script Windows `run_terminalmc.bat` per installazione dipendenze e avvio rapido.
- Script Unix/Linux/macOS `run_terminalmc.sh` per installazione dipendenze e avvio rapido.
- Gestione errori di avvio con generazione automatica di `terminalmc_crash.log`.

### Changed

- Aggiornato `main.py` per mostrare un errore leggibile se `blessed` non è installato.
- Aggiornato `main.py` per non chiudere immediatamente la finestra in caso di eccezione non gestita.
- Aggiornato `ISTRUZIONI.md` con sezione Windows / Alacritty e diagnostica crash.

## [0.1.0-alpha] - 2026-07-16

### Added

#### Step 1 - Setup ambientale, game loop e HUD

- Inizializzazione del terminale tramite `blessed`.
- Modalità fullscreen.
- Cursore nascosto.
- Input raw/cbreak non bloccante.
- Game loop asincrono reale basato su `asyncio`.
- Calcolo del Delta Time.
- Tetto massimo a 60 FPS.
- HUD in tempo reale con:
  - FPS reali basati sul frame time;
  - coordinate giocatore X, Y, Z;
  - blocco selezionato;
  - mirino centrale `+`.

#### Step 2 - Mondo e generazione procedurale voxel

- Rappresentazione del mondo tramite dizionario tridimensionale di voxel.
- Coordinate voxel intere `(x, y, z)`.
- Generazione del terreno procedurale in puro Python.
- Rumore matematico stratificato tramite composizione sinusoidale deterministica.
- Blocchi differenziati tramite carattere Unicode `█` e colori TrueColor ANSI:
  - Erba verde;
  - Terra marrone;
  - Pietra grigia;
  - Legno marrone scuro;
  - Foglie verde scuro.
- Alberi procedurali composti da tronco e chioma.

#### Step 3 - Motore di rendering raycasting 3D e movimento telecamera

- Sistema di movimento in prima persona.
- Movimento orizzontale con `W`, `A`, `S`, `D`.
- Salto con `Spazio`.
- Gravità basilare.
- Gestione della caduta sul blocco solido più alto.
- Rotazione visuale tramite frecce direzionali:
  - yaw con freccia sinistra/destra;
  - pitch con freccia su/giù.
- Motore di raycasting 3D applicato ai voxel.
- Lancio di un raggio per ogni cella dello schermo.
- Calcolo dell'intersezione con il blocco più vicino.
- Calcolo della distanza dalla camera.
- Calcolo della normale della faccia colpita.
- Shading TrueColor dinamico basato su distanza e orientamento della faccia.
- Double buffering logico tramite composizione completa del frame in memoria e scrittura ANSI singola.

#### Step 4 - Meccaniche di mining, building e hotbar

- Hotbar funzionante con selezione tramite tasti numerici `1`-`5`.
- Tasto `E` per mining del blocco mirato.
- Tasto `Q` per building sulla faccia libera del blocco mirato.
- Calcolo dell'intersezione del raggio centrale.
- Range massimo di interazione.
- Controllo anti-compenetrazione per evitare di piazzare blocchi dentro il giocatore.

[Unreleased]: https://example.local/terminalmc/compare/v0.1.0-alpha...HEAD
[0.1.0-alpha]: https://example.local/terminalmc/releases/tag/v0.1.0-alpha

## [0.1.1-alpha] - 2026-07-16

### Fixed

- Corretto orientamento verticale del renderer 3D.
- Risolto bug del mondo visualizzato sottosopra causato dal vettore `up` della camera calcolato con prodotto vettoriale invertito.
- La base camera ora usa `forward x right`, producendo `up=(0, 1, 0)` con yaw e pitch neutri.

## [0.1.2-alpha] - 2026-07-16

### Added

- Menu principale terminale con voci:
  - `Crea nuovo mondo`;
  - `Carica mondo`;
  - `Info, autore e collegamenti`;
  - `Esci`.
- Sezione autore e collegamenti nel menu principale.
- Sistema di salvataggio progressi in `./worlds/<nome_mondo>.json`.
- Salvataggio automatico all'uscita dal gioco.
- Salvataggio manuale in gioco con `P` oppure `F5`.
- Caricamento del mondo salvato più recente dal menu principale.
- File `SALVATAGGI.md` con documentazione dedicata sui progressi.
- Script `uninstall_deps.bat` per disinstallare le dipendenze su Windows.
- Script `uninstall_deps.sh` per disinstallare le dipendenze su Linux/macOS.

### Changed

- HUD aggiornato con indicazione del comando di salvataggio manuale.
- `main.py` aggiornato alla versione logica `0.1.2-alpha` per supportare menu e persistenza.

## [0.1.3-alpha] - 2026-07-16

### Added

- Sistema multilingua con inglese predefinito e italiano selezionabile dal menu.
- Voce menu `Language: English` / `Lingua: Italiano` per cambiare lingua.
- Creazione nuovo mondo con scelta manuale del nome.
- Selettore salvataggi per scegliere quale mondo caricare.
- Supporto mouse SGR per Alacritty:
  - click nel menu;
  - movimento/drag per ruotare la visuale;
  - click sinistro per mining;
  - click destro per building.
- Script `TerminalMC.bat` per avvio tramite `alacritty.exe` posizionato nella root del progetto.
- Script `run_alacritty.bat` dedicato all'avvio forzato con Alacritty.
- File `_alacritty_entry.bat` come entrypoint Windows interno.
- File `ALACRITTY.md` con istruzioni specifiche per `alacritty.exe` nella root del progetto.

### Changed

- Inglese impostato come lingua predefinita dell'interfaccia.
- Renderer migliorato con illuminazione direzionale, fog più morbido e dithering Unicode `░▒▓█`.
- HUD aggiornato con controlli mouse.
- Salvataggi aggiornati alla versione logica `0.1.3-alpha`.

## [0.1.4-alpha] - 2026-07-16

### Fixed

- Risolto comportamento ambiguo/ricorsivo degli script Windows.
- `run_terminalmc.bat` ora avvia sempre nella console corrente e non richiama più `TerminalMC.bat`.
- `TerminalMC.bat` ora è l'unico launcher con fallback automatico verso console corrente se `alacritty.exe` non esiste.
- `run_alacritty.bat` ora forza l'avvio con `alacritty.exe` locale senza fallback.
- Corretto comando Alacritty usando `--working-directory` e comando `cmd.exe /K` più robusto.

### Added

- `install_deps.bat` per installare solo le dipendenze senza avviare il gioco.

## [0.1.5-alpha] - 2026-07-16

### Fixed

- Resa reale e più robusta la lettura mouse accumulando le sequenze ESC parziali restituite da `blessed.inkey()`.
- Evitato che un evento mouse iniziato con `ESC` venga interpretato come uscita immediata dal menu o dal gioco.
- Aggiunto supporto mouse mode `1003` per ricevere anche il movimento senza pulsanti premuti.
- Aggiunto fallback per sequenze freccia ANSI raw quando Blessed non le classifica come `KEY_UP`, `KEY_DOWN`, `KEY_LEFT`, `KEY_RIGHT`.

### Added

- File `mouse_test.py` per verificare se Alacritty/PTY sta realmente inoltrando gli eventi mouse SGR a Python.

## [0.1.6-alpha] - 2026-07-16

### Added

- Root launcher `start_game.bat` come pre-menu esterno a TerminalMC.
- Cartella `scripts/` per tutti gli script di avvio, installazione, disinstallazione, test e utility.
- File `scripts/version` come unica sorgente della versione applicativa.
- Cartella `docs/` per tutta la documentazione Markdown.
- Apertura documentazione tramite `scripts/open_docs.bat`, con priorità a `docs/md.exe` e fallback su `md.exe` nel PATH o Notepad.
- Cartella `log/` per log di crash, stdout, stderr, installazione dipendenze, disinstallazione e mouse test.
- Fallback mouse nativo opzionale tramite `pynput`, utile quando Windows/ConPTY/Alacritty non inoltrano gli eventi mouse SGR al processo Python.

### Changed

- `main.py` legge la versione da `scripts/version` tramite `read_game_version()`.
- Crash log spostato da root progetto a `log/terminalmc_crash.log`.
- `start_game.bat` consente di scegliere come eseguire TerminalMC:
  - Alacritty;
  - console corrente;
  - installazione dipendenze;
  - disinstallazione dipendenze;
  - apertura documentazione;
  - test mouse.
- `scripts/run_alacritty.bat` usa il comando verificato: `start alacritty.exe -e cmd.exe /k "scripts\\run_console.bat"`.
- `requirements.txt` include `pynput` per mouse nativo opzionale.

### Fixed

- Evitato il loop tra launcher separando chiaramente `start_game.bat`, `scripts/run_console.bat` e `scripts/run_alacritty.bat`.

## [0.1.7-alpha] - 2026-07-16

### Fixed

- Corretto `scripts/run_console.bat`: non redirige più `stdout` del gioco in un file, perché una TUI deve scrivere direttamente nel terminale.
- Corretto apparente blocco all'avvio causato dalla redirezione del rendering ANSI verso `log/terminalmc_stdout.log`.
- Separati chiaramente avvio gioco e test mouse: `scripts/run_console.bat` esegue solo `main.py`, mentre `scripts/run_mouse_test.bat` esegue solo `mouse_test.py`.

### Changed

- Tutti i log generati dagli script ora includono data e ora nel nome file.
- I crash log Python ora vengono salvati come `log/terminalmc_crash_<timestamp>.log`.
- I log stderr del gioco ora vengono salvati come `log/terminalmc_stderr_<timestamp>.log`.
- I log installazione/disinstallazione dipendenze ora sono `dependency_install_<timestamp>.log` e `dependency_uninstall_<timestamp>.log`.
- Il mouse test ora salva eventi in `log/mouse_test_events_<timestamp>.log`.

## [0.1.8-alpha] - 2026-07-16

### Fixed

- Disabilitato mouse mode ANSI `1003 any-motion`, che su Windows/Alacritty può generare un flood di eventi e bloccare la TUI appena si muove il mouse.
- Il movimento nativo continuo tramite `pynput` non viene più applicato al gioco per evitare saturazione del loop.
- Gli eventi mouse SGR di solo movimento con `button=3` vengono ignorati nel gioco.
- Il mouse in gioco ora resta focalizzato sui click: sinistro mining, destro building; il look resta affidabile con frecce direzionali.

### Added

- `scripts/pre_menu.py`: pre-menu Python cliccabile con mouse, richiamato da `start_game.bat`.
- Log azioni centralizzato `log/actions_<timestamp>.log`.
- Logging del pre-menu esterno:
  - apertura launcher;
  - click mouse;
  - selezione tastiera;
  - script eseguiti.
- Logging del menu interno TerminalMC:
  - opzione scelta;
  - cambio lingua;
  - creazione mondo;
  - nome mondo inserito;
  - mondo caricato;
  - apertura info;
  - uscita.
- Logging azioni significative in gioco:
  - mining;
  - building;
  - save manuale;
  - hotbar;
  - uscita.

### Changed

- `start_game.bat` ora avvia prima il pre-menu Python mouse-aware e usa il menu batch solo come fallback se `blessed` non è installato.
- Gli script preservano lo stesso timestamp e lo stesso action log lungo l'intera sessione launcher/gioco.

## [0.1.9-alpha] - 2026-07-16

### Added

- Avviso HUD `Hai raggiunto la fine del mondo` / `You reached the end of the world` quando il giocatore prova a superare il bordo del mondo.
- Messaggio HUD `Salvataggio in corso...` / `Saving in progress...` durante le operazioni di salvataggio.
- Messaggio HUD di salvataggio completato con percorso del file mondo.
- Opzione nel menu principale interno per il salvataggio automatico:
  - disattivato;
  - ogni 10 minuti;
  - ogni 20 minuti;
  - ogni 30 minuti.
- Logging action-log del cambio intervallo autosave.
- Logging action-log del raggiungimento bordo mondo.

### Changed

- Mouse nativo `pynput` riabilitato per movimento camera, ma con clamp severo sul delta per evitare blocchi/flood.
- Mouse mode ANSI `1003 any-motion` resta disabilitato; i click e il drag SGR rimangono supportati.
- `scripts/run_alacritty.bat` avvia Alacritty con font piccolo e finestra ampia tramite opzioni:
  - `font.size=5.0`;
  - `window.dimensions.columns=180`;
  - `window.dimensions.lines=52`.

### Fixed

- Blocco causato dal movimento mouse libero mitigato tramite disabilitazione del flood SGR e clamp del movimento nativo.

### Added in 0.1.9-alpha patch

- Tasto `O` in gioco per ciclare rapidamente l'intervallo di autosave senza tornare al menu principale.
- HUD aggiornato con indicazione `O autosave`.

## [0.1.10-alpha] - 2026-07-16

### Changed

- Spostati `main.py`, `mouse_test.py` e `requirements.txt` dentro `scripts/` perché sono componenti eseguibili/script del progetto.
- `main.py` ora calcola la root progetto partendo dalla cartella `scripts/`, quindi continua a usare correttamente `worlds/`, `docs/`, `log/` e `scripts/version`.
- `mouse_test.py` ora calcola correttamente la root progetto quando viene eseguito da `scripts/`.
- `scripts/run_console.bat`, `scripts/install_deps.bat`, `scripts/run_mouse_test.bat` e script shell aggiornati per usare `scripts/requirements.txt`, `scripts/main.py` e `scripts/mouse_test.py`.
- Alacritty viene ora cercato in `deps/alacritty.exe` invece che nella root del progetto.

### Added

- Cartella `deps/` per binari locali come `alacritty.exe`.
- File `docs/STRUCTURE.md` con la nuova struttura del progetto.

## [0.1.11-alpha] - 2026-07-16

### Added

- Aggiunta opzione `7. Esci` nel menu documentazione `scripts/open_docs.bat`.
- Aggiunto documento `STRUCTURE.md` anche al menu documentazione.
- Logging opzionale dell'apertura documenti nel file action log quando `TERMINALMC_ACTION_LOG` è definito.

### Changed

- `scripts/open_docs.bat` ora torna al menu documentazione dopo aver aperto un file, invece di chiudersi subito.

## [0.1.12-alpha] - 2026-07-16

### Changed

- `requirements.txt` spostato nuovamente nella root del progetto per seguire la convenzione Python standard.
- Aggiornati gli script di installazione/avvio per usare `requirements.txt` dalla root invece di `scripts/requirements.txt`.

## [0.1.13-alpha] - 2026-07-16

### Fixed

- Ripristinato `start_game.bat` come pre-menu batch classico e stabile, evitando il pre-menu Python fullscreen come avvio predefinito.
- Il pre-menu Python mouse-aware resta disponibile solo come opzione sperimentale `7. Pre-menu mouse sperimentale`.
- Corretto layout del launcher principale per evitare visualizzazioni "storte" su console Windows/Alacritty.

### Changed

- `start_game.bat` ora mostra un menu testuale semplice, allineato e compatibile con CMD/Alacritty.
- Aggiornata numerazione del menu launcher: `8. Esci`.

## [0.1.14-alpha] - 2026-07-16

### Changed

- Ripristinati `main.py`, `mouse_test.py` e `requirements.txt` nella root del progetto per compatibilità con launcher, IDE e comandi diretti.
- Aggiornati gli script in `scripts/` per lanciare `main.py` e `mouse_test.py` dalla root.
- Aggiornata `docs/STRUCTURE.md` con la struttura root-first.

### Fixed

- Risolti problemi causati dallo spostamento dei file Python principali dentro `scripts/`.

## [0.1.15-alpha] - 2026-07-16

### Fixed

- Corretto crash all'avvio: `MainMenu.autosave_minutes` veniva letto da `build_options()` prima di essere inizializzato.

### Added

- Aggiunto `scripts/open_logs.bat` come menu per consultare i log.
- Aggiunta voce `7. Vedi log` nel launcher principale `start_game.bat`.
- Aggiunta voce `View logs` nel pre-menu mouse sperimentale.
- Il menu log permette di:
  - aprire la cartella `log/`;
  - aprire l'ultimo action log;
  - aprire l'ultimo crash log;
  - aprire l'ultimo stderr del gioco;
  - aprire l'ultimo dependency install log;
  - aprire l'ultimo mouse test events log;
  - listare gli ultimi 20 log.

### Changed

- Rinumerato il launcher principale: `9. Esci`.
