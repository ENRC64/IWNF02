# Leitfaden für Fachanwender

Dieser Leitfaden zeigt, wie du mit der Vorlage ein eigenes kleines Tool baust.
Du brauchst dafür kein Git-Wissen. Die technischen Schritte erledigt der KI-Assistent.
Für den Start brauchst du etwa 15 Minuten.

## Was du brauchst

- Ein GitHub-Konto mit Zugriff auf die Vorlage
- Einen KI-Assistenten, der in deinem Repository arbeiten darf, z. B. Claude Code oder GitHub Copilot
- Einen Ansprechpartner aus der IT (IT-Betreuung)

## 1. Projekt anlegen

### 1.1 Repository aus der Vorlage erzeugen (etwa 2 Minuten)

1. Öffne die Vorlage auf GitHub und klicke oben rechts auf **Use this template** → **Create a new repository**.
2. Gib einen kurzen Namen ein, zum Beispiel `fahrtenbuch`.
3. Wähle die Sichtbarkeit:
   - Im Firmenkonto (GitHub Team oder Enterprise): **Private**.
   - Im kostenlosen Konto: **Public**. Nur so funktionieren Schutzregel und Veröffentlichung.
     Dann gilt besonders: keine echten Kunden- oder Personaldaten ins Projekt.
4. Klicke auf **Create repository**.

Wichtig: GitHub kopiert dabei nur die Dateien. Labels, die Schutzregel für `main` und das Board fehlen noch.
Das erledigen die nächsten beiden Schritte.

### 1.2 Projekt einrichten lassen (etwa 5 Minuten)

1. Öffne den KI-Assistenten im neuen Repository und schreibe: *„Richte das Projekt ein.“*
2. Der Assistent führt `scripts/einrichten.sh` aus. Das Skript legt Labels und die Schutzregel an,
   schaltet die Veröffentlichung ein und sorgt dafür, dass erledigte Branches gelöscht werden.
3. Danach fragt der Assistent nach den Angaben für den Steckbrief `PROJEKT.md`:
   Name, Verantwortlicher, Zweck, Nutzer, Daten. Antworte einfach in normalen Sätzen.
4. Der Assistent stellt den Steckbrief als Pull Request ein. Sobald die Prüfung grün ist,
   sagst du „passt“, und er übernimmt die Änderung.

### 1.3 Board anlegen (etwa 3 Minuten)

Das Board zeigt dir jederzeit, welche Wünsche offen sind, woran gerade gearbeitet wird und was fertig ist.

1. Öffne das Vorlage-Board (Link bei der IT-Betreuung erfragen).
2. Klicke oben rechts auf **⋯** → **Make a copy**, wähle dein Konto als Besitzer und gib einen Namen ein.
3. Im neuen Board: **⋯** → **Workflows** → **Auto-add to project** → **Edit**.
   Wähle als Filter dein neues Repository, klicke **Save** und schalte den Workflow auf **On**.

Die Spalten und Regeln werden mitkopiert:

| Spalte | Bedeutung | Wie eine Karte dorthin kommt |
|---|---|---|
| Backlog | Wunsch ist notiert | automatisch, sobald ein Issue angelegt wird |
| Bereit | Wunsch ist klar genug zum Umsetzen (Definition of Ready) | du oder der Assistent ziehen die Karte |
| In Arbeit | wird gerade umgesetzt | du oder der Assistent ziehen die Karte |
| Prüfung | Pull Request ist offen, Prüfung läuft oder wartet auf deine Freigabe | automatisch |
| Erledigt | Änderung ist übernommen | automatisch nach der Freigabe |

Ohne Vorlage-Board: **Projects** → **New project** → **Board**, Spalten wie oben benennen
und unter **Workflows** bei „Pull request linked to issue“ den Status **Prüfung** einstellen.

## 2. Wünsche beschreiben

Sag dem Assistenten, was das Tool können soll, zum Beispiel:

> „Ich möchte eine Tabelle, in die ich Fahrten eintrage. Unten soll die Summe der Kilometer stehen.“

Der Assistent macht daraus ein Issue mit Akzeptanzkriterien und fragt nach, wenn etwas unklar ist.
Du siehst alle Wünsche auf dem Board. Einen Fehler meldest du genauso: beschreibe, was passiert und was du erwartet hast.

## 3. Änderungen freigeben

Der Assistent setzt jede Änderung in einem eigenen Pull Request um. Danach läuft automatisch die **Prüfung**:

| Prüfung | Was sie macht |
|---|---|
| Projektsteckbrief | Ist `PROJEKT.md` vollständig? |
| Code-Prüfung | Findet typische Programmierfehler |
| Tests | Rechnet das Tool richtig? |
| Geheimnis-Suche | Steht irgendwo ein Passwort oder Schlüssel im Code? |
| Abhängigkeiten | Haben verwendete Bibliotheken bekannte Sicherheitslücken? |

Ist etwas rot, steht im Pull Request ein Kommentar „Prüfung fehlgeschlagen“. Der Assistent liest ihn
und behebt das Problem selbst. Du musst dafür nichts tun.

Ist alles grün, sagt dir der Assistent, was sich geändert hat. Schau dir die Änderung an und sag
„passt“ oder was anders sein soll. Erst dann wird sie übernommen. Solange die Prüfung rot ist,
lässt GitHub keine Übernahme zu.

## 4. Tool benutzen

Nach jeder Freigabe wird das Tool automatisch veröffentlicht. Das dauert etwa eine halbe Minute.
Den Link nennt dir der Assistent. Du findest ihn auch auf der Startseite des Repositories rechts unter **Deployments**.

## Wichtige Regeln

- Keine Passwörter, Schlüssel oder echten Kundendaten in den Chat oder in Dateien schreiben.
  Ist doch einmal ein echter Schlüssel ins Projekt geraten, sofort die IT-Betreuung informieren:
  Der Schlüssel muss erneuert werden, auch wenn die Prüfung ihn gefunden hat.
- Ändert sich, welche Daten das Tool verarbeitet, den Steckbrief anpassen lassen und die IT-Betreuung
  informieren (Label `it-pruefen`).
- Bei Problemen hilft die IT-Betreuung, siehe Abschnitt „Hilfe“ im README.
