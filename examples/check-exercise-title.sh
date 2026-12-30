#!/bin/sh
# Verifie que le titre d'un exercice n'est jamais seul en bas de page : quand l'enonce
# commence par une ligne vide, le titre est un paragraphe a lui seul, et la page pouvait
# etre coupee juste apres. Defaut silencieux : le document compile sans avertissement.
#
# Convention, posee par variants/exercise-title-corps.tex : chaque TITRE<x> a son
# ENONCE<x>, sur la meme page. Temoin negatif : variants/exercise-title-alone.tex.
#
# Usage : check-exercise-title.sh <fichier.pdf>
# Sortie : 0 si tout est conforme ; 1 sinon, avec « titre seul ».
#
# Necessite pdftotext (poppler-utils). Absent -> averti, non bloquant.

set -eu

pdf="${1:?usage: check-exercise-title.sh <fichier.pdf>}"

if ! command -v pdftotext >/dev/null 2>&1; then
  echo "  (pdftotext absent : verification du titre des exercices ignoree)" >&2
  exit 0
fi

pdftotext -enc UTF-8 "$pdf" - | awk '
  BEGIN { RS = "\f" }
  { s = $0
    while (match(s, /(TITRE|ENONCE)[0-9]+(FIN|BIS)/)) {
      m = substr(s, RSTART, RLENGTH); s = substr(s, RSTART + RLENGTH)
      if (sub(/^TITRE/, "", m)) title[m] = NR
      else { sub(/^ENONCE/, "", m); body[m] = NR }
    } }
  END {
    for (m in title) {
      n++
      if (title[m] != body[m]) {
        print "titre seul : " m ", titre page " title[m] ", enonce page " body[m]
        bad = 1
      }
    }
    if (!n) { print "aucun marqueur dans le PDF"; bad = 1 }
    exit bad
  }'
