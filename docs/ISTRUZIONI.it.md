# Istruzioni TerminalMC

## Avvio rapido

Dalla root del progetto esegui:

```bat
start_game.bat
```

Il launcher è bilingue. L'inglese è la lingua predefinita. Usa l'opzione `9. Cambia lingua in italiano` per passare all'italiano.

## Opzioni launcher

```text
1. Avvia in Alacritty (consigliato)
2. Avvia nella console corrente
3. Installa/Aggiorna dipendenze
4. Disinstalla dipendenze
5. Apri menu documentazione
6. Test mouse
7. Vedi log
8. Pre-menu mouse mode (sperimentale)
9. Switch language to English
10. Esci
```

## Comandi di gioco

```text
W/A/S/D        Movimento
Frecce         Rotazione camera yaw/pitch
Mouse          Visuale, se il mouse nativo è disponibile
Click sx/E     Mina il blocco mirato
Click dx/Q     Piazza il blocco selezionato
Spazio         Salto
1-5            Selezione blocco hotbar
P o F5         Salvataggio manuale
O              Cambia intervallo autosave
ESC            Menu pausa
CTRL+C         Uscita di emergenza
```

## Menu pausa

Premi `ESC` durante il gioco. Il menu pausa contiene:

```text
Continua il gioco
Salvataggio automatico: disattivato / ogni 10 / 20 / 30 min
Esci dal gioco
```

## Salvataggi

I mondi vengono salvati come file JSON in:

```text
worlds/<nome_mondo>.json
```

Il gioco controlla anche vecchie posizioni compatibili, come `scripts/worlds/`.

## Log

I log sono salvati in:

```text
log/
```

Il file diagnostico più utile è:

```text
log/actions_<timestamp>.log
```

## Persistenza autosave

L'intervallo di autosalvataggio viene salvato nel file mondo come `autosave_minutes`. Quando carichi un mondo, TerminalMC ripristina l'intervallo salvato con quel mondo.

Il menu interno non ripete più continuamente il percorso salvataggi/log in ogni schermata.

## Menu documentazione localizzato

Il menu documentazione ora segue la lingua del launcher.

- Launcher in inglese: mostra i documenti `.en.md`.
- Launcher non in inglese: mostra i documenti localizzati disponibili senza messaggi di avviso.
- `CHANGELOG.md` e `arenaai.md` restano solo in inglese e vengono mostrati come file normali.

## Opzioni uscita menu pausa

Il menu pausa ora ha due azioni separate:

```text
Salva ed esci
Esci senza salvare
```

Il titolo della finestra/terminale mostra gli FPS correnti durante il gioco. A risoluzioni terminale molto alte il renderer usa un campionamento adattivo per restare più fluido.

Il test mouse si può chiudere con `ESC` oppure `Q`.

## Messaggi di sistema localizzati

Gli script launcher, i menu utility, la diagnostica mouse e gli errori di avvio ora seguono la lingua selezionata nel launcher.

L'avviso di fine mondo viene mostrato quando ti avvicini al bordo del mondo generato o provi a superarlo.

## Altezza giocatore

Il corpo collisione del giocatore è alto esattamente 2 blocchi. La camera/altezza occhi è a `1.62` blocchi sopra i piedi.
