#!/bin/sh
# Verifie la page de partie (ocots-book) :
#
# - le texte d'une partie est sur la page de son titre, et le chapitre deux pages
#   plus loin (le verso est blanc) ; de meme pour une partie sans texte ;
# - la mise en page de ce texte ne reste pas dans le chapitre ;
# - aucun avertissement « depasse sa page ».
#
# Convention : les marqueurs PARTIEUN, TEXTEUN, CHAPITREUN, PARTIEDEUX,
# CHAPITREDEUX, et une ligne PARTCHECK dans le journal. Temoin negatif :
# variants/part-page-long.tex.
#
# Usage : check-part-page.sh <fichier.pdf> <fichier.log>
# Sortie : 0 si tout est conforme ; 1 sinon.
#
# Necessite pdftotext (poppler-utils). Absent -> averti, non bloquant.

set -eu

pdf="${1:?usage: check-part-page.sh <fichier.pdf> <fichier.log>}"
log="${2:?usage: check-part-page.sh <fichier.pdf> <fichier.log>}"
status=0

if grep -aq "depasse sa page" "$log"; then
  echo "le texte d'une partie depasse sa page"
  status=1
fi
if ! grep -aq "PARTCHECK 0.0pt [1-9]" "$log"; then
  echo "le chapitre garde la mise en page de la partie : $(grep -a PARTCHECK "$log" || echo rien)"
  status=1
fi

if ! command -v pdftotext >/dev/null 2>&1; then
  echo "  (pdftotext absent : verification des pages de partie ignoree)" >&2
  exit $status
fi

text=$(mktemp)
trap 'rm -f "$text"' EXIT
pdftotext -enc UTF-8 "$pdf" "$text"
page() {
  awk -v m="$1" 'BEGIN { RS = "\f" } index($0, m) { print NR; exit }' "$text"
}

p1=$(page PARTIEUN); t1=$(page TEXTEUN); c1=$(page CHAPITREUN)
p2=$(page PARTIEDEUX); c2=$(page CHAPITREDEUX)
if [ -z "$p1" ] || [ "$t1" != "$p1" ] || [ "$c1" != "$((p1 + 2))" ]; then
  echo "partie page ${p1:-?}, son texte page ${t1:-?}, son chapitre page ${c1:-?}"
  status=1
fi
if [ -z "$p2" ] || [ "$c2" != "$((p2 + 2))" ]; then
  echo "partie sans texte page ${p2:-?}, son chapitre page ${c2:-?}"
  status=1
fi

exit $status
