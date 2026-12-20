#!/bin/sh
# Verifie la ponctuation des titres composes en anglais (lang=en).
#
# Les titres d'exercice et de corrige ecrivaient `~:' en dur : l'espace
# francaise avant le deux-points restait en anglais (ocots/latex-template#150).
# Defaut silencieux : le document compile sans avertissement.
#
# Usage : check-colon.sh <fichier.pdf>   (compose avec lang=en, solutions=end)
# Sortie : 0 si aucun deux-points n'est precede d'une espace ; 1 sinon.
#
# Necessite pdftotext (poppler-utils). Absent -> averti, non bloquant.

set -eu

pdf="${1:?usage: check-colon.sh <fichier.pdf>}"

if ! command -v pdftotext >/dev/null 2>&1; then
  echo "  (pdftotext absent : verification des deux-points ignoree)" >&2
  exit 0
fi

nbsp=$(printf '\302\240')
text=$(pdftotext -enc UTF-8 "$pdf" - 2>/dev/null | tr '\n' ' ' | sed "s/$nbsp/ /g")
status=0

titles=$(printf '%s\n' "$text" | grep -aoE '(Exercise|Solution to Exercise) [0-9.]+[^:]{0,40}:?' || true)
if [ -z "$titles" ]; then
  echo "aucun titre d'exercice ou de corrige trouve"; status=1
fi
bad=$(printf '%s\n' "$titles" | grep -aE ' :$' || true)
if [ -n "$bad" ]; then
  echo "espace avant le deux-points :"; printf '%s\n' "$bad" | sed 's/^/  /'; status=1
fi
printf '%s\n' "$titles" | grep -aq 'Solution to' || { echo "titre de corrige absent"; status=1; }

exit $status
