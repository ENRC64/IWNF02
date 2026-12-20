#!/usr/bin/env bash
# Fasst die Ergebnisse der Prüfung zusammen.
# Bei Fehlern entsteht ein Kommentar im Pull Request, den ein KI-Assistent direkt abarbeiten kann.
set -uo pipefail

MARKE="<!-- pruefbericht -->"
bericht="pruefbericht.md"
fehler=0

{
  echo "$MARKE"
  echo "## Prüfung fehlgeschlagen"
  echo
  echo "Hinweis an den KI-Assistenten: Arbeite die Punkte unten ab, pushe die Korrektur in diesen Branch und warte auf die neue Prüfung."
  echo
} > "$bericht"

while IFS='|' read -r name ergebnis logdatei hinweis; do
  [ -z "$name" ] && continue
  if [ "$ergebnis" = "success" ]; then
    echo "OK: $name"
    continue
  fi
  fehler=1
  echo "FEHLER: $name ($ergebnis)"
  {
    echo "### ❌ $name"
    echo
    echo "**Was tun:** $hinweis"
    echo
    echo '<details><summary>Ausgabe (letzte 40 Zeilen)</summary>'
    echo
    echo '```'
    tail -n 40 "$logdatei" 2>/dev/null || echo "Keine Ausgabe vorhanden."
    echo '```'
    echo '</details>'
    echo
  } >> "$bericht"
done <<< "$ERGEBNISSE"

if [ "$fehler" -eq 0 ]; then
  echo "Alle Prüfungen bestanden."
  printf '%s\n## Prüfung bestanden\n\nAlle Prüfungen sind grün.\n' "$MARKE" > "$bericht"
fi

cat "$bericht" >> "$GITHUB_STEP_SUMMARY"

# Kommentar im Pull Request anlegen oder den alten aktualisieren
if [ -n "${PR_NUMMER:-}" ]; then
  alt=$(gh api "repos/$GITHUB_REPOSITORY/issues/$PR_NUMMER/comments" --paginate \
        --jq ".[] | select(.body | startswith(\"$MARKE\")) | .id" | tail -n 1)
  if [ -n "$alt" ]; then
    gh api -X PATCH "repos/$GITHUB_REPOSITORY/issues/comments/$alt" -F body=@"$bericht" > /dev/null
  elif [ "$fehler" -eq 1 ]; then
    gh api "repos/$GITHUB_REPOSITORY/issues/$PR_NUMMER/comments" -F body=@"$bericht" > /dev/null
  fi
fi

exit "$fehler"
