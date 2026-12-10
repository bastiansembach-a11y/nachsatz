# Nachsatz – Hinweise für KI-Assistenten

Nachsatz ist eine macOS-App (Swift 6, SwiftPM, macOS 26+, Apple Silicon), die in fast jeder App
Textvervollständigung anzeigt. Das Sprachmodell (Gemma 4 E2B) läuft lokal über llama.cpp.
Keine Cloud, kein Konto, keine Telemetrie – das gilt auch für neuen Code.

## Aufbau

- `Sources/NachsatzCore/` – Logik ohne UI (Engine, Joiner, Proof, Memory, Llama, Style)
- `Sources/Nachsatz/` – die App: Overlay, Accessibility-Leser (`AXReader.swift`), Tastatur (`KeyTap.swift`), Fenster
- `Sources/Check/` – Logik-Tests, `Sources/Compare/` – Modellvergleich
- `data/proof-*.json` – Testdaten; **nicht auf `proof-2.json` optimieren**

## Befehle

```bash
swift run -c release Check --logic                 # Logik-Tests
./build.sh                                         # baut Nachsatz.app
Nachsatz.app/Contents/MacOS/Nachsatz --selftest out.png
```

## Regeln

- `NachsatzCore` bleibt frei von UI und AppKit-Fenstern.
- Ohne volles Xcode fehlt das `@State`-Makro: `@Local` benutzen (siehe `Theme.swift`).
- Accessibility nie vom Main Thread aufrufen, außer für Nachsatz' eigene Fenster.
- Nie Text loggen. Längen, Rollen und Zeiten sind in Ordnung.
- Keine Workarounds für Apps, die Accessibility-Abfragen ablehnen.
- Text ersetzen muss sicher bleiben: lesen und vergleichen, markieren, erneut vergleichen, dann tippen.
- Wer Prompts oder Filter ändert, nennt `Compare`-Zahlen von vorher und nachher.
- Einrückung: 4 Leerzeichen, LF, UTF-8 (siehe `.editorconfig`).
