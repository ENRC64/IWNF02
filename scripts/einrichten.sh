#!/usr/bin/env bash
# Richtet ein neues Repository aus der Vorlage ein: Labels, Schutz für main, GitHub Pages.
# Ausführen im Repository-Ordner mit angemeldeter GitHub CLI:  bash scripts/einrichten.sh
set -euo pipefail

repo=$(gh repo view --json nameWithOwner --jq .nameWithOwner)
echo "Richte $repo ein …"

# 1. Labels
label() { gh label create "$1" --color "$2" --description "$3" --force > /dev/null; echo "Label: $1"; }
label "idee"      "0E8A16" "Neuer Wunsch oder neue Funktion"
label "fehler"    "D73A4A" "Etwas funktioniert nicht"
label "bereit"    "1D76DB" "Erfüllt die Definition of Ready"
label "blockiert" "B60205" "Kommt gerade nicht weiter"
label "it-pruefen" "FBCA04" "IT-Betreuung soll sich das ansehen (z. B. Daten, Sicherheit)"

# 2. Schutz für main: nur per Pull Request, Prüfung muss grün sein, kein Force-Push, kein Löschen
gh api -X POST "repos/$repo/rulesets" --input - > /dev/null <<'JSON'
{
  "name": "main schützen",
  "target": "branch",
  "enforcement": "active",
  "conditions": { "ref_name": { "include": ["~DEFAULT_BRANCH"], "exclude": [] } },
  "rules": [
    { "type": "deletion" },
    { "type": "non_fast_forward" },
    { "type": "pull_request", "parameters": {
        "required_approving_review_count": 0,
        "dismiss_stale_reviews_on_push": false,
        "require_code_owner_review": false,
        "require_last_push_approval": false,
        "required_review_thread_resolution": false } },
    { "type": "required_status_checks", "parameters": {
        "strict_required_status_checks_policy": false,
        "required_status_checks": [ { "context": "pruefung" } ] } }
  ]
}
JSON
echo "Schutzregel für main angelegt."

# 3. GitHub Pages über GitHub Actions
gh api -X POST "repos/$repo/pages" -f build_type=workflow > /dev/null 2>&1 \
  && echo "GitHub Pages eingeschaltet." \
  || echo "GitHub Pages ist schon eingeschaltet oder in diesem Konto nicht verfügbar."

# 4. Branches nach dem Merge automatisch löschen
gh api -X PATCH "repos/$repo" -F delete_branch_on_merge=true > /dev/null
echo "Fertig. Jetzt PROJEKT.md ausfüllen."
