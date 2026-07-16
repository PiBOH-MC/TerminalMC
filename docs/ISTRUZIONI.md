# Istruzioni TerminalMC

## Avvio rapido

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install blessed
python3 main.py
```

## Terminale consigliato

Usare Alacritty con supporto TrueColor 24-bit.

## Controlli

- `WASD`: movimento
- `Spazio`: salto
- `Frecce`: rotazione visuale e pitch
- `1`-`5`: selezione blocco hotbar
- `E`: mining
- `Q`: building
- `ESC` o `CTRL+C`: uscita

## File del progetto

- `arenaai.md`: contesto tecnico, SemVer, changelog e istruzioni.
- `main.py`: sorgente completo eseguibile.
- `ISTRUZIONI.md`: guida rapida separata.

## Windows / Alacritty

Non avviare il gioco facendo doppio click diretto su `main.py`, perché la finestra può chiudersi subito in caso di errore.

Metodo consigliato:

```powershell
cd C:\percorso\TerminalMC
python -m pip install -r requirements.txt
python main.py
```

In alternativa puoi usare:

```bat
run_terminalmc.bat
```

## Crash log

Se TerminalMC si chiude subito, ora genera un file:

```text
terminalmc_crash.log
```

Aprilo e controlla il traceback. Le cause più comuni sono:

1. `blessed` non installato.
2. Python non presente nel PATH.
3. Avvio tramite doppio click invece che da shell.
4. Terminale Windows non configurato correttamente per ANSI/TrueColor.

## Menu principale

All'avvio TerminalMC mostra un menu principale con:

- `Crea nuovo mondo`
- `Carica mondo`
- `Info, autore e collegamenti`
- `Esci`

Comandi menu:

- `Freccia Su/Giù` oppure `W/S`: selezione
- `INVIO` oppure `Spazio`: conferma
- `ESC`: esci

## Salvataggi

I progressi vengono salvati in:

```text
./worlds/<nome_mondo>.json
```

Salvataggio automatico: quando esci dal gioco.

Salvataggio manuale in gioco:

```text
P oppure F5
```

## Disinstallazione dipendenze

Windows:

```bat
uninstall_deps.bat
```

Linux/macOS:

```bash
./uninstall_deps.sh
```

Gli script disinstallano le dipendenze Python ma non cancellano `worlds/`.

## Multilingua

TerminalMC ora supporta:

- English: lingua predefinita.
- Italiano: selezionabile dal menu principale con `Language: English` / `Lingua: Italiano`.

## Nuovo flusso mondi

Dal menu principale puoi:

1. Creare un nuovo mondo scegliendo manualmente il nome.
2. Caricare un mondo scegliendolo dalla lista dei salvataggi disponibili.
3. Usare mouse o tastiera nel menu.

## Mouse

In Alacritty sono abilitati gli eventi mouse SGR:

- Drag/movimento mouse: ruota la visuale.
- Click sinistro: mining.
- Click destro: building.
- Click nel menu: selezione voce.

## Qualità grafica

Il renderer ora usa:

- shading TrueColor più ricco;
- illuminazione direzionale;
- fog dinamico;
- dithering Unicode con `░`, `▒`, `▓`, `█` per migliorare la profondità percepita.

## Avvio obbligatorio/consigliato con alacritty.exe nella root

Struttura attesa:

```text
TerminalMC/
├─ alacritty.exe
├─ TerminalMC.bat
├─ run_alacritty.bat
├─ main.py
└─ requirements.txt
```

Avvio consigliato su Windows:

```bat
TerminalMC.bat
```

oppure:

```bat
run_alacritty.bat
```

## Correzione launcher Windows

Da ora gli script sono separati:

- `run_terminalmc.bat`: avvia nella console corrente, NON apre Alacritty.
- `TerminalMC.bat`: launcher principale; usa `alacritty.exe` se presente, altrimenti fallback console.
- `run_alacritty.bat`: forza Alacritty e mostra errore se `alacritty.exe` manca.
- `install_deps.bat`: installa solo le dipendenze.

Se Alacritty mostra errori di comando non supportato, usa temporaneamente:

```bat
run_terminalmc.bat
```

oppure aggiorna Alacritty e verifica che `alacritty.exe` sia davvero nella root del progetto.

## Test mouse

Se il mouse non sembra funzionare, esegui:

```bat
python mouse_test.py
```

Poi muovi il mouse e prova click sinistro/destro.
Se non compaiono eventi `MOUSE`, il problema è nel terminale/PTY o nel modo in cui Alacritty sta lanciando la shell.
Se compaiono eventi, il gioco li riceve correttamente.

## Nuova struttura launcher 0.1.6-alpha

La root del progetto ora contiene un solo launcher consigliato:

```bat
start_game.bat
```

Tutti gli script sono nella cartella:

```text
scripts/
```

La documentazione è nella cartella:

```text
docs/
```

I log sono nella cartella:

```text
log/
```

La versione viene letta da:

```text
scripts/version
```

## Pre-TerminalMC menu

`start_game.bat` mostra un menu esterno con:

1. Avvia in Alacritty.
2. Avvia nella console corrente.
3. Installa/Aggiorna dipendenze.
4. Disinstalla dipendenze.
5. Apri documentazione con `md.exe`.
6. Test mouse.
7. Esci.

## Mouse su Windows / Alacritty

Il gioco ora prova due sistemi:

1. Mouse terminale SGR ANSI.
2. Mouse nativo opzionale tramite `pynput`.

Se il mouse SGR non arriva da Alacritty/ConPTY, `pynput` permette comunque al gioco di leggere movimento e click a livello sistema operativo.

## Nota importante su log e TUI

Dalla versione `0.1.7-alpha`, `scripts/run_console.bat` non redirige più `stdout` del gioco nei log.
TerminalMC è una TUI: se `stdout` viene rediretto, il renderer ANSI finisce nel file di log e il gioco sembra bloccato.

I log ora hanno data e ora nel nome, per esempio:

```text
log/dependency_install_20260716_143500.log
log/terminalmc_stderr_20260716_143500.log
log/terminalmc_crash_20260716_143500.log
log/mouse_test_events_20260716_143500.log
```

Per avviare il gioco usa:

```bat
start_game.bat
```

poi scegli:

```text
1. Avvia in Alacritty
```

oppure:

```text
2. Avvia nella console corrente
```

Il test mouse è separato ed è solo l'opzione:

```text
6. Test mouse
```

Nel test mouse è normale vedere molte righe `SGR MOUSE` e `NATIVE MOVE`: quello non è il gioco, è solo il diagnostico. Premi `ESC` per uscire.

## Action log

Ogni sessione crea un log azioni con timestamp:

```text
log/actions_<YYYYMMDD_HHMMSS>.log
```

Questo file registra:

- cosa viene scelto nel pre-menu;
- click e selezioni del pre-menu;
- cosa viene scelto nel menu interno del gioco;
- nome del mondo creato;
- mondo caricato;
- cambio lingua;
- mining/building/click significativi;
- save manuali;
- uscita.

Non registra gli spostamenti continui in gioco, per evitare file enormi.

## Mouse stabile

Dalla versione `0.1.8-alpha` il mouse mode `1003 any-motion` è disabilitato perché può bloccare la TUI su Windows/Alacritty.
Il gioco usa il mouse principalmente per click:

- click sinistro: mining;
- click destro: building;
- click nei menu: selezione.

Per ruotare la visuale usa le frecce direzionali. Il drag mouse SGR può funzionare, ma il movimento libero non viene più processato.
