#!/bin/sh
# Verifie la place reservee devant un titre de section (ocots-book).
#
# - Cas 1 : un titre qui tient sur la page avec son texte y reste ; TeX coupait
#   devant lui et laissait un grand blanc.
# - Cas 2 : un titre ne reste pas seul au bas d'une page devant une boite
#   secable : il est sur la page de la boite.
# - Cas 3 : une sous-section qui tient avec le debut de son texte reste en bas de page.
# Defauts silencieux : le document compile sans avertissement.
#
# Convention, posee par variants/heading-space-corps.tex : les marqueurs
# AVANTUN, TITREUN, TEXTEUN, puis AVANTDEUX, TITREDEUX, BOITEDEUX, puis
# AVANTTROIS, TITRETROIS, TEXTETROIS. Temoins negatifs :
# variants/heading-space-needspace.tex (cas 1), variants/heading-space-exact.tex
# (cas 2) et variants/heading-space-large.tex (cas 3).
#
# Usage : check-heading-space.sh <fichier.pdf>
# Sortie : 0 si tout est conforme ; 1 sinon, avec « cas 1 », « cas 2 » ou « cas 3 ».
#
# Necessite pdftotext (poppler-utils). Absent -> averti, non bloquant.

set -eu

pdf="${1:?usage: check-heading-space.sh <fichier.pdf>}"
status=0

if ! command -v pdftotext >/dev/null 2>&1; then
  echo "  (pdftotext absent : verification de la place devant les titres ignoree)" >&2
  exit 0
fi

text=$(mktemp)
trap 'rm -f "$text"' EXIT
pdftotext -enc UTF-8 "$pdf" "$text"

# La premiere page qui porte le marqueur (le document n'a pas de table des matieres).
page() {
  awk -v m="$1" 'BEGIN { RS = "\f" } index($0, m) { print NR; exit }' "$text"
}

before=$(page AVANTUN); title=$(page TITREUN); body=$(page TEXTEUN)
if [ -z "$title" ] || [ "$title" != "$before" ] || [ "$title" != "$body" ]; then
  echo "cas 1 : le titre tient page ${before:-?}, il est page ${title:-?} (texte page ${body:-?})"
  status=1
fi

title=$(page TITREDEUX); box=$(page BOITEDEUX)
if [ -z "$title" ] || [ "$title" != "$box" ]; then
  echo "cas 2 : le titre est page ${title:-?}, sa boite page ${box:-?}"
  status=1
fi

before=$(page AVANTTROIS); title=$(page TITRETROIS); body=$(page TEXTETROIS)
if [ -z "$title" ] || [ "$title" != "$before" ] || [ "$title" != "$body" ]; then
  echo "cas 3 : le titre tient page ${before:-?}, il est page ${title:-?} (texte page ${body:-?})"
  status=1
fi

exit $status
