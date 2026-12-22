#!/bin/sh
# Verifie la notice d'un TD (\notice{...}, ocourses/demo-course.dev#127) : elle est
# dans le pied de la premiere page, sous le texte, et sur aucune autre page.
# Defaut silencieux : le document compile sans avertissement.
#
# Convention, posee par variants/td-notice.tex : la notice contient
# « NOTICECHECK », le texte de la premiere page « Première page. », et le document
# a au moins deux pages. Temoin negatif : variants/td-notice-every.tex.
#
# Usage : check-td-notice.sh <fichier.pdf>
# Sortie : 0 si tout est conforme ; 1 sinon.
#
# Necessite pdftotext (poppler-utils). Absent -> averti, non bloquant.

set -eu

pdf="${1:?usage: check-td-notice.sh <fichier.pdf>}"

if ! command -v pdftotext >/dev/null 2>&1; then
  echo "  (pdftotext absent : verification de la notice de TD ignoree)" >&2
  exit 0
fi

status=0
first=$(pdftotext -layout -enc UTF-8 -f 1 -l 1 "$pdf" - 2>/dev/null)
order=$(printf '%s\n' "$first" | grep -aoE 'Première page|NOTICECHECK' | tr '\n' ',')
if [ "$order" != "Première page,NOTICECHECK," ]; then
  echo "premiere page : le texte puis la notice attendus, trouve : ${order:-rien}"
  status=1
fi

others=$(pdftotext -layout -enc UTF-8 -f 2 "$pdf" - 2>/dev/null)
if ! printf '%s\n' "$others" | grep -aq "Seconde page"; then
  echo "le document n'a pas de seconde page : la verification ne prouve rien"
  status=1
fi
if printf '%s\n' "$others" | grep -aq "NOTICECHECK"; then
  echo "la notice est repetee apres la premiere page"
  status=1
fi

exit $status
