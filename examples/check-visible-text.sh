#!/bin/sh
# Verifie que chaque mot d'un PDF se VOIT : pdftotext trouve aussi un texte blanc
# sur blanc. Les titres des enonces en forme `plain' (theme paper, boxform=plain)
# l'etaient : tcolorbox compose un titre en blanc par defaut, pense pour un
# bandeau de couleur, que `blanker' retire. Defaut silencieux.
#
# Chaque page est rendue en niveaux de gris ; le rectangle de chaque mot
# (pdftotext -bbox) doit contenir au moins deux teintes nettement differentes.
# Cela vaut aussi pour un texte clair sur un bandeau fonce.
#
# Usage : check-visible-text.sh <fichier.pdf>   (0 si conforme, 1 sinon)
#
# Necessite pdftotext et pdftoppm (poppler-utils). Absents -> averti, non bloquant.

set -eu

pdf="${1:?usage: check-visible-text.sh <fichier.pdf>}"

if ! command -v pdftotext >/dev/null 2>&1 || ! command -v pdftoppm >/dev/null 2>&1; then
  echo "  (pdftotext ou pdftoppm absent : verification du texte visible ignoree)" >&2
  exit 0
fi

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

pages=$(pdfinfo "$pdf" | awk '/^Pages:/ {print $2}')
status=0
p=1
while [ "$p" -le "$pages" ]; do
  # A 72 dpi un pixel vaut un point : les rectangles s'appliquent tels quels.
  pdftoppm -gray -r 72 -f "$p" -l "$p" -singlefile "$pdf" "$tmp/page"
  # En-tete PGM : « P5 », « largeur hauteur », « 255 », puis un octet par pixel.
  size=$(head -n 2 "$tmp/page.pgm" | tail -n 1)
  w=${size% *}
  h=${size#* }
  pdftotext -enc UTF-8 -f "$p" -l "$p" -bbox "$pdf" "$tmp/words.html"
  tail -c $((w * h)) "$tmp/page.pgm" | od -v -An -tu1 |
    LC_ALL=C awk -v w="$w" -v h="$h" -v page="$p" '
      function attr(name,   s) {
        if (!match($0, name "=\"[^\"]*\"")) return 0
        s = substr($0, RSTART, RLENGTH); sub(/^[^"]*"/, "", s); sub(/"$/, "", s)
        return s + 0
      }
      FILENAME != "-" {
        if ($0 !~ /<word /) next
        n++
        x0[n] = int(attr("xMin")); x1[n] = int(attr("xMax"))
        y0[n] = int(attr("yMin")); y1[n] = int(attr("yMax"))
        text = $0; sub(/^[^>]*>/, "", text); sub(/<\/word>.*$/, "", text)
        word[n] = text
        next
      }
      { for (i = 1; i <= NF; i++) px[count++] = $i }
      END {
        bad = 0
        for (k = 1; k <= n; k++) {
          lo = 255; hi = 0
          for (y = y0[k]; y <= y1[k] && y < h; y++)
            for (x = x0[k]; x <= x1[k] && x < w; x++) {
              if (x < 0 || y < 0) continue
              v = px[y * w + x] + 0
              if (v < lo) lo = v
              if (v > hi) hi = v
            }
          if (hi - lo < 40) { printf "page %d : « %s » invisible\n", page, word[k]; bad = 1 }
        }
        exit bad
      }
    ' "$tmp/words.html" - || status=1
  p=$((p + 1))
done

exit $status
