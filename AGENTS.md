# Instructions pour les agents

Langue de ce dépôt : français. Les noms de commandes et d'environnements sont en anglais.

Les règles communes aux dépôts de l'auteur sont dans `rules/RULES.md` (sous-module agent-rules) : les lire d'abord.

- **Un énoncé se colle tel quel d'un support à l'autre** (article, polycopié, transparents, TD, examen) : une commande existe dans tous les supports, ou la documentation dit où elle manque.
- **Un nom est un contrat** : des cours et des articles l'écrivent. On ajoute un nom, on garde l'ancien dans `tex/ocots-compat.sty` ; en retirer un est un changement majeur.
- **Une commande nouvelle ou changée** va avec sa ligne dans `doc/`, son usage dans `examples/`, et `vocabulaire.json` si elle en relève.
- **Un défaut silencieux** (la compilation passe, le rendu est faux) reçoit d'abord un contrôle vu en échec, sur le modèle de `examples/check-*.sh`.
- **Avant de pousser** : `make -C examples`, qui compile les exemples et lance les contrôles.
- Ce qui change le rendu se montre avant d'être fusionné : captures avant et après dans la PR.
