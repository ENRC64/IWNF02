# Vibe-Coding-Vorlage

Diese Vorlage ist ein Startpunkt für kleine interne Tools, die mit einem KI-Assistenten entwickelt werden („Vibe-Coding“).
Sie sorgt dafür, dass auch Projekte von Fachanwendern ohne IT-Erfahrung nach festen Regeln entstehen:
nachvollziehbar, getestet, geprüft und für die IT sichtbar.

## Was drin ist

| Bereich | Wo | Zweck |
|---|---|---|
| Projektsteckbrief | `PROJEKT.md` | Wer ist verantwortlich, wofür ist das Tool, welche Daten verarbeitet es |
| Regeln für den KI-Assistenten | `AGENTS.md`, `CLAUDE.md`, `.github/copilot-instructions.md` | Fester Arbeitsablauf: Issue, Branch, Pull Request, Tests, keine Geheimnisse |
| Rollen und Spielregeln | `docs/rollen.md`, `docs/definition-of-ready.md`, `docs/definition-of-done.md` | Wer macht was, wann ist eine Aufgabe startklar und wann fertig |
| Vorlagen | `.github/ISSUE_TEMPLATE/`, `.github/pull_request_template.md` | Einfache Formulare für Ideen, Fehler und Änderungen |
| Prüfung | `.github/workflows/pruefung.yml` | Tests, Code-Prüfung, Suche nach Geheimnissen, Prüfung der Abhängigkeiten |
| Bereitstellung | `.github/workflows/bereitstellung.yml` | Veröffentlicht das Tool nach jeder Freigabe automatisch |
| Einrichtung | `scripts/einrichten.sh` | Legt Labels und Schutzregeln im neuen Repository an |
| Beispiel-App | `app/`, `tests/` | Kleine Startseite mit Test, damit die Prüfung von Anfang an läuft |

## Schnellstart

1. Auf GitHub **Use this template** → **Create a new repository** wählen, Sichtbarkeit **Private**.
2. Den KI-Assistenten im neuen Repository starten und sagen: *„Richte das Projekt ein.“*
   Der Assistent führt `scripts/einrichten.sh` aus und füllt mit dir den Steckbrief `PROJEKT.md`.
3. Ab jetzt einfach beschreiben, was das Tool können soll. Der Assistent legt dafür Issues an,
   arbeitet in einem eigenen Branch und stellt einen Pull Request. Du gibst ihn frei, wenn alles grün ist.

Die ausführliche Anleitung steht in [docs/leitfaden.md](docs/leitfaden.md).

## Lokal testen

```bash
npm test
```

Benötigt wird nur Node.js ab Version 20. Es gibt keine weiteren Abhängigkeiten.

## Hilfe

Bei Problemen oder Fragen hilft die IT-Betreuung. So erreichst du sie:

1. Sag dem KI-Assistenten, was nicht klappt. Er legt dafür ein Issue an.
2. Das Issue bekommt das Label `it-pruefen`. Damit sieht die IT-Betreuung es auf ihrer Liste.

Bei Fragen zu Daten oder Sicherheit immer zuerst die IT-Betreuung fragen.
