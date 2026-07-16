# Salvataggi TerminalMC

## Percorso salvataggi

I progressi del mondo vengono salvati in:

```text
worlds/<nome_mondo>.json
```

## Quando salva il gioco

- Quando esci dal gioco.
- Manualmente con `P` o `F5`.
- Automaticamente se l'autosave è attivo.

## Intervalli autosave

L'autosave può essere configurato dal menu principale interno o dal menu pausa:

```text
disattivato -> 10 min -> 20 min -> 30 min -> disattivato
```

Puoi anche premere `O` durante il gioco per cambiare intervallo.

## Cosa viene salvato

- Tutti i blocchi voxel, inclusi blocchi minati e piazzati.
- Posizione del giocatore.
- Yaw/pitch della camera.
- Slot hotbar selezionato.
- Nome mondo e metadati del salvataggio.

## Caricamento mondi

Il menu di caricamento controlla:

```text
worlds/
scripts/worlds/
<directory corrente>/worlds/
```

Il selettore mondi mostra il percorso relativo di ogni salvataggio.
