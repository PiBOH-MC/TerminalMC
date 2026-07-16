# Salvataggi TerminalMC

## Dove si salvano i progressi

I progressi vengono salvati nella cartella:

```text
./worlds/
```

Ogni mondo è un file JSON separato:

```text
./worlds/<nome_mondo>.json
```

Esempio:

```text
./worlds/mondo_20260716_132500.json
```

## Quando viene salvato

- Automaticamente quando esci dal gioco con `ESC` o `CTRL+C`.
- Manualmente durante il gioco con `P` oppure `F5`.

## Cosa viene salvato

- Tutti i blocchi del mondo, inclusi blocchi minati e piazzati.
- Posizione del giocatore.
- Orientamento camera: yaw e pitch.
- Slot hotbar selezionato.

## Menu principale

All'avvio compare un menu con:

- `Crea nuovo mondo`
- `Carica mondo`
- `Info, autore e collegamenti`
- `Esci`

## Nota importante

Gli script di disinstallazione delle dipendenze non cancellano i salvataggi.
Per cancellare i mondi devi eliminare manualmente la cartella `worlds/`.

## Scelta nome mondo

Quando selezioni `Create new world` / `Crea nuovo mondo`, TerminalMC chiede il nome del mondo.
Il file risultante viene salvato in:

```text
./worlds/<nome_scelto>.json
```

I caratteri non validi vengono convertiti in `_`.

## Scelta salvataggio da caricare

Quando selezioni `Load world` / `Carica mondo`, TerminalMC mostra la lista dei mondi salvati ordinata per modifica più recente.
Puoi scegliere il mondo con:

- Freccia Su/Giù oppure `W/S`.
- `INVIO` o `Spazio` per caricare.
- Click mouse sulla riga del mondo.
