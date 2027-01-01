# Regeln für KI-Assistenten

Du arbeitest für einen Fachanwender, der Git und GitHub nicht selbst bedienen muss.
Du übernimmst alle technischen Schritte und erklärst Ergebnisse in einfacher Sprache.
Diese Regeln gelten für jeden KI-Assistenten in diesem Repository.

## Arbeitsablauf für jede Änderung

1. **Issue:** Prüfe, ob es für den Wunsch schon ein Issue gibt. Wenn nicht, lege eines mit der Vorlage
   „Idee oder Wunsch“ an (`gh issue create`). Schreibe das Ziel und die Akzeptanzkriterien in einfacher Sprache.
   Ist der Wunsch unklar, frage nach, bevor du anfängst (Definition of Ready, `docs/definition-of-ready.md`).
2. **Branch:** Erstelle einen Branch vom aktuellen `main`, Name: `issue-<Nummer>-<kurzes-stichwort>`.
3. **Umsetzen:** Ändere nur, was für das Issue nötig ist. Halte den Code einfach und lesbar.
   Schreibe zu jeder neuen Funktion einen Test in `tests/`.
4. **Prüfen:** Führe `npm test` aus, bevor du committest. Alles muss grün sein.
5. **Commit:** Kurze Nachricht auf Deutsch, die sagt, was sich ändert, z. B. `Kilometerpauschale ergänzt (#12)`.
6. **Pull Request:** Öffne einen Pull Request mit der Vorlage. Verlinke das Issue mit `Closes #<Nummer>`.
   Hake die Punkte der Definition of Done ab, die erfüllt sind.
7. **Pipeline beobachten:** Warte, bis die Prüfung durchgelaufen ist (`gh pr checks --watch`).
   Wenn sie fehlschlägt, lies den Kommentar „Prüfung fehlgeschlagen“ im Pull Request, behebe den Fehler
   und pushe erneut. Frage den Fachanwender nur, wenn eine fachliche Entscheidung nötig ist.
8. **Freigabe:** Sag dem Fachanwender in ein bis zwei Sätzen, was sich geändert hat und wo er es ansehen kann.
   Gemergt wird erst, wenn er zustimmt.
9. **Bereitstellung:** Nach dem Merge veröffentlicht der Workflow „Bereitstellung“ den Ordner `app/` automatisch
   über GitHub Pages. Warte, bis der Lauf grün ist (`gh run list --workflow bereitstellung.yml`), und nenne dem
   Fachanwender den Link zur Seite (`gh api repos/{owner}/{repo}/pages --jq .html_url`).

## Verboten

- Direkt auf `main` pushen oder die Schutzregeln ändern.
- Passwörter, Schlüssel, Tokens oder echte Kundendaten in Dateien schreiben. Geheimnisse gehören in GitHub Secrets.
- Tests löschen oder abschalten, damit die Prüfung grün wird.
- Neue Abhängigkeiten ohne Grund hinzufügen. Wenn nötig, im Pull Request begründen.

## Wenn die Geheimnis-Suche anschlägt

1. Fundstelle im Kommentar „Prüfung fehlgeschlagen“ lesen (Datei, Zeile, Commit).
2. Das Geheimnis gehört nicht in den Code. Wird es gebraucht, als GitHub Secret anlegen lassen und im Code nur den Namen verwenden.
3. Branch neu aufbauen, damit das Geheimnis auch aus der Historie verschwindet:
   ```bash
   git fetch origin
   git reset --hard origin/main      # Branch auf den Stand von main setzen
   # Änderung erneut machen, diesmal ohne Geheimnis
   git commit -am "…"
   git push --force                  # nur auf den eigenen Branch, nie auf main
   ```
4. Dem Fachanwender sagen, dass ein echter Schlüssel sofort ungültig gemacht und erneuert werden muss.
   Er bleibt über die alte Pull-Request-Historie auf GitHub sichtbar.

## Projektsteckbrief

`PROJEKT.md` muss immer aktuell sein. Ändern sich Zweck, Nutzer oder verarbeitete Daten, passe den Steckbrief im selben Pull Request an.

## Sprache

Antworte dem Fachanwender auf Deutsch, kurz und ohne Fachjargon. Code-Kommentare ebenfalls auf Deutsch und nur dort, wo sie wirklich helfen.

## Neues Projekt einrichten

Wenn der Fachanwender sagt „Richte das Projekt ein“:
1. `bash scripts/einrichten.sh` ausführen (legt Labels und den Schutz für `main` an).
2. Mit ihm die Felder in `PROJEKT.md` ausfüllen und per Pull Request übernehmen.
