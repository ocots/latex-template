#!/bin/sh
# Verifie la page de garde d'un polycopie (ocots-book).
#
# - La version (\version{...}) est sur la page de titre, sous la date ; elle
#   tombait seule en haut de la page ii (ocourses/demo-course.dev#42).
# - Dans la table des matieres, seuls les numeros de page sont des liens
#   (linktoc=page de hyperref, qui vaut 2) : toute l'entree prenait la couleur
#   des liens.
# Defauts silencieux : le document compile sans avertissement.
#
# Convention, posee par variants/poly-front.tex : la date contient
# « DATECHECK », la version « VERSIONCHECK », et le journal une ligne
# « TOCCHECK linktoc=<n> ». Temoin negatif : variants/poly-front-old.tex.
#
# Usage : check-poly-front.sh <fichier.pdf> <fichier.log>
# Sortie : 0 si tout est conforme ; 1 sinon.
#
# Necessite pdftotext (poppler-utils). Absent -> averti, non bloquant.

set -eu

pdf="${1:?usage: check-poly-front.sh <fichier.pdf> <fichier.log>}"
log="${2:?usage: check-poly-front.sh <fichier.pdf> <fichier.log>}"
status=0

if grep -aq "TOCCHECK linktoc=2" "$log"; then :; else
  echo "table des matieres : linktoc=page attendu, trouve : $(grep -a 'TOCCHECK' "$log" || echo rien)"
  status=1
fi

if ! command -v pdftotext >/dev/null 2>&1; then
  echo "  (pdftotext absent : verification de la page de titre ignoree)" >&2
  exit $status
fi

title=$(pdftotext -enc UTF-8 -f 1 -l 1 "$pdf" - 2>/dev/null)
order=$(printf '%s\n' "$title" | grep -aoE 'DATECHECK|VERSIONCHECK' | tr '\n' ' ')
if [ "$order" != "DATECHECK VERSIONCHECK " ]; then
  echo "page de titre : la date puis la version attendues, trouve : ${order:-rien}"
  status=1
fi

exit $status
