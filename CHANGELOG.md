<!-- LTeX: language=fr-FR -->

# Journal des versions

Une section par version, la plus récente en haut. La section « Non publié »
reçoit les changements au fil des PR ; elle devient `## vX.Y.Z — AAAA-MM-JJ`
dans la PR de version, dont la fusion pose le tag. Politique de version : [README](README.md#versions).

---

## v1.26.2 — 2027-01-01

### Modifié

- Le contrôle des règles communes en CI utilise `ocots/agent-rules/actions/check@v0.11.1`. Aucune interface ne change.

---

## v1.26.1 — 2026-12-30

### Corrigé

- **Titre d'un exercice seul en bas de page** : quand l'énoncé, ou le corrigé, commence par une ligne vide, son titre est un paragraphe à lui seul, et la page pouvait être coupée juste après. Le titre reste maintenant avec le début du texte, et la boîte commence à la page suivante s'il reste moins de trois lignes. Contrôlé par `check-exercise-title.sh`.

---

## v1.26.0 — 2026-12-30

### Modifié

- **Page de partie** (`ocots-book`) : le texte d'une partie est sous son titre, sur la même page, dans une colonne plus étroite. Il était seul sur une autre page, après un verso blanc. Une partie prend deux pages avant son premier chapitre, au lieu de quatre. Un texte trop long pour la page est signalé par un avertissement. Contrôlé par `check-part-page.sh`.
- **Place devant un titre** (`ocots-book`) : la page n'est coupée devant une sous-section que s'il reste moins de huit lignes, au lieu de douze, et devant une section moins de neuf, au lieu de treize. Un titre qui tient avec le début de son texte reste donc en bas de page, au lieu de laisser un blanc. Il ne reste toujours pas seul devant une boîte. Contrôlé par `check-heading-space.sh` (cas 3).

---

## v1.25.2 — 2026-12-29

### Corrigé

- **Grand blanc devant un titre** (`ocots-book`) : la place réservée devant une section ou une sous-section (`\needspace`, v1.17.1) pouvait faire couper la page devant le titre alors qu'il tenait avec sa suite. Elle n'est plus demandée que près du bas de la page. Un titre ne reste toujours pas seul devant une boîte. Le harnais `examples/` contrôle les deux cas (`check-heading-space.sh`).

### Ajouté

- **Couleurs du thème `ocots`** : un contrôle vérifie en CI que les six couleurs des encadrés sont celles de `design-tokens` (`.github/scripts/verifier-couleurs`). Le gabarit n'en dépend pas : il reste utilisable seul.
- **Documentation** de `vcenterpage`, `\veps` et `\vphi`.

### Obsolète

- **`todolist`** (environnement vide) et les anciens noms de `ocots-compat.sty` : ils restent définis, et disparaîtront dans une prochaine version majeure, quand les anciens cours ne monteront plus de version.

---

## v1.25.1 — 2026-12-24

### Corrigé

- **Titres invisibles** : avec la classe `ocots-paper`, et avec `boxform=plain` dans tous les thèmes, le titre de certains énoncés et exercices s'imprimait en blanc sur blanc (seul le « . » apparaissait). Il est désormais noir. Le harnais `examples/` refuse un mot présent dans le texte du PDF mais invisible sur la page (`check-visible-text.sh`).

---

## v1.25.0 — 2026-12-24

### Modifié

- **Renvois `cleveref` : le nom est dans le lien.** Le template passe `nameinlink` à `cleveref` : « Théorème 1.2 » est un seul lien, au lieu du seul numéro. Le texte composé ne change pas.

---

## v1.24.0 — 2026-12-22

### Ajouté

- **`\notice{…}`** pour les TD et les examens (`ocots-td`, `ocots-exam`) : une notice courte (journal des versions, licence…), en petit à droite du pied de la première page, et d'elle seule. Même commande que pour le polycopié, où elle est au bas de la page de titre. Facultative ; absente, rien ne change (ocourses/demo-course.dev#127).

---

## v1.23.0 — 2026-12-21

### Ajouté

- **Institutions machine-readable** : `institutions.json` déclare les identifiants de `institution=`, le nom accessible de chaque établissement et son fichier de logo, pour les outils hors LaTeX. La représentation LaTeX `tex/ocots-institutions.def` est générée depuis cette source et vérifiée par `.github/scripts/verifier-institutions` ; ajouter un établissement ne demande plus d'éditer `ocots-institution.sty` (ocourses/demo-course.dev#69).

---

## v1.22.0 — 2026-12-21

### Ajouté

- **`\notice{…}`** (`ocots-book`) : une notice courte — licence, « comment ce cours est fait »… — imprimée en petit au bas de la page de titre, au-dessus des logos. Facultative ; absente, rien ne change (ocourses/demo-course.dev#68).

---

## v1.21.1 — 2026-12-20

### Corrigé

- **Deux-points des titres en anglais** : avec `lang=en`, les titres composés par le template gardaient l'espace insécable du français (`Exercise 1.4.1 (solution p. 5) :`). Chaque fichier de langue définit désormais `\ocots@colon` (`~:` en français, `:` en anglais), que les titres d'exercice et de corrigé, les lignes de barème, `supplement`, `reminder`, les annotations de brouillon et la bannière d'article utilisent. `make check` relit `variants/en-end.pdf` avec `check-colon.sh` (ocots/latex-template#150).

---

## v1.21.0 — 2026-12-20

### Modifié

- **Table des matières du polycopié** (`ocots-book`) : seuls les numéros de page sont des liens et prennent la couleur des liens ; le texte des entrées reste dans l'encre, comme dans `ocots-paper` (`linktoc=page`). Toute l'entrée était en bleu (ocourses/demo-course.dev#42).

- **Workflow de release** : il appelle l'action commune `ocots/agent-rules/actions/release@v0.2.0` au lieu de sa propre copie ; `notes-de-version` est retiré (sa copie prenait la section `v1.2.1-rc.1` pour `v1.2.1`). La procédure ne change pas.

- **README** : le lien vers `ocots-lint` donne sa nouvelle adresse, `ocourses/lint` (ocots/agent-rules#2).

- **Workflow de release** : fusionner la PR qui transforme « Non publié » en
  `## vX.Y.Z — date` pose le tag et crée la release ; plus de tag poussé à la main.

- **Nom** : le dépôt s'appelle désormais `ocots/latex-template` (c'était `ocots/ocots-latex-template`, et avant `ocourses/ocots-latex-template` ; les anciennes adresses redirigent). Le README donne la nouvelle adresse, en HTTPS, et l'exemple `examples/content/text.tex` aussi. Les noms du code restent : `ocots-*.sty`, la classe `ocots-paper`, `vocabulaire.json` (ocots/agent-rules#2).

### Ajouté

- **`\version{…}`** (`ocots-book`) : la version du document, imprimée en petit sur la page de titre, sous la date. Facultative : sans elle, rien ne change. Elle évite de poser la version après `\maketitle`, où elle tombait seule en haut de la page ii (ocourses/demo-course.dev#42).

- **Harnais** : `variants/poly-front` et son témoin négatif `variants/poly-front-old`, lus par `check-poly-front.sh` (version sur la page de titre, `linktoc=page`).

- **Licence** : MIT ([`LICENSE`](LICENSE)).

- **Tests de `verifier-vocabulaire`** (`.github/scripts/tests/`) : un témoin par sorte d'incohérence (une copie de `vocabulaire.json` altérée d'un point, que le script doit refuser) et la lecture des sources ; lancés par le workflow Vocabulaire.

- **CI des exemples** (`.github/workflows/exemples.yml`) : le harnais de non-régression (`make all` dans `examples/`, puis `make check`) tourne sur les PR qui touchent `tex/`, `assets/` ou `examples/`, sur `main` et à la demande, dans TeX Live complet, avec `pdftotext` exigé ; il ne tournait qu'à la main.

### Corrigé

- **`verifier-vocabulaire`** : un environnement dont la définition ajoute un préfixe au label, sans `ancienne_syntaxe` dans `vocabulaire.json` ou absent du fichier, faisait planter le script (`KeyError`) au lieu de dire quoi corriger.

---

## v1.20.2 — 2026-12-13

### Corrigé

- **Table des matières (`ocots-paper`) : les numéros de page n'étaient pas
  alignés à droite.** La boîte de `\contentspage` valait `\@pnumwidth`,
  évalué dans la fonte de l'entrée : en gras ou en `\large` (sections,
  parties) elle dépassait la réserve et le numéro entrait dans la marge —
  chaque niveau avait son bord droit. La boîte prend maintenant la largeur
  de la réserve (`\rightskip` + `\parfillskip`) ; la colonne est alignée
  quel que soit le niveau, et un numéro trop large déborde sur les points
  de conduite plutôt que dans la marge.

---

## v1.20.1 — 2026-12-12

### Corrigé

- **`\idx` et `\idxdef` (`ocots-paper`) avalaient l'espace suivant** : « \idxdef{system} of » donnait « systemof ». Le `\ignorespaces` final est retiré.

---

## v1.20.0 — 2026-12-12

### Ajouté

- **Index des notions pour `ocots-paper`** : `\idx{terme}` (usage) et
  `\idxdef{terme}` (définition, page en gras) indexent et impriment le terme ;
  `\printindex` compose l'index sur deux colonnes, en fin de document, avec
  une entrée dans la table des matières. `makeindex` est lancé par `latexmk`
  (`$makeindex = 'makeindex %O -o %D %S';`). Variante `paper-index`.

### Modifié

- **Support `paper` : titres, table des matières, date.** `amsart` donne des
  titres très discrets ; `ocots-paper` les redessine, avec les couleurs du
  thème. Les parties ouvrent une page (étiquette « Partie I », titre en
  grand, filet), numérotées en chiffres romains. Les sections, sous-sections
  et sous-sous-sections passent en 17, 14 et 12 pt, leur numéro prenant la
  couleur d'accent du thème. Les `\paragraph` sont en gras, avec retrait.
  La table des matières est refaite avec `titletoc` : une colonne de numéros
  par niveau (plus de chevauchement au-delà de 9 sections), points de
  conduite, sections en gras, parties détachées ; seuls les numéros de page
  portent la couleur des liens. Le bloc de titre met le titre et l'auteur en
  grand, et affiche la date (`\today` par défaut, `\date{...}` la remplace,
  `\date{}` la supprime) sous l'auteur, au lieu d'une note de bas de page.
  Le contournement `\l@section` que les documents devaient poser devient
  inutile. Les petites capitales dans un titre en gras ne retombent plus en
  bas de casse (« Font shape bx/sc undefined ») : repli sur les petites
  capitales de graisse normale.

---

## v1.19.0 — 2026-12-01

### Ajouté

- **Figure ou tableau dans une boîte** (preuve, remarque, énoncé…) :
  `figure`, `figure*`, `table` et `table*` écrits dans une boîte ne font plus
  échouer la compilation (« Not in outer par mode »). Ils sont mis en file et
  posés juste après la boîte la plus externe, comme des flottants ordinaires :
  placement, numéro, ordre et `\label` conservés, espacement entre boîtes
  inchangé. Rien ne change hors boîte ni en diapositives. Les styles de boîte
  se terminent par un style commun `ocots@box@late`, appliqué après le thème
  (#137). Variante de non-régression `float-in-box`, relue par
  `check-float-in-box.sh`.

---

## v1.18.0 — 2026-11-30

### Ajouté

- **Clé `note=` des exercices** (`exercise`, `exercise*`) : nomme un exercice
  sans perdre l'en-tête habituel. `\begin{exercise}[note={Méthode de tir}]`
  donne « Exercice 3.6.7 (Méthode de tir) (solution p. 46) : », et le corrigé
  reporté reprend la note (« Solution de l'Exercice 3.6.7 (Méthode de tir)
  p. 46 : »). Sans note, aucune parenthèse. Même clé que les boîtes de
  résultats (#121).

### Corrigé

- **Thème `charter` : « Command \nplus already defined »** : `newtxmath` et
  `stmaryrd` définissent tous deux `\nplus`. L'erreur, tolérée par le
  Makefile des exemples, arrêtait la compilation sous `-halt-on-error` et
  donnait un code de sortie 1. Le thème libère le nom avant `newtxmath` ; la
  tolérance du Makefile disparaît (#120).
- **`enumerate` sans option sous beamer** (support `slides`) : `enumitem`
  remplaçait l'`enumerate` de beamer et, sans clé `label`, bouclait
  (« TeX capacity exceeded, grouping levels=255 »). Le support pose un libellé
  par défaut (`1.`, `(a)`, `i.` aux couleurs de beamer) ; `\begin{enumerate}`
  fonctionne donc sans contournement (#131). Variante de non-régression
  `slides-enumerate`.
- **Titre des boîtes non numérotées** (`theorem*`, `definition*`,
  `proposition*`, `corollary*`, `conjecture*`) : sans numéro, l'intitulé et le
  titre se suivaient sans séparation (« Définition Problème de contrôle
  optimal »). Un point les sépare désormais : « Définition. Problème de
  contrôle optimal ». Les boîtes numérotées ne changent pas.

---

## v1.17.1 — 2026-11-29

### Corrigé

- **Titre seul en bas de page devant une boîte** (`ocots-book`) : devant une
  boîte sécable (hypothèse, remarque…), le `\nobreak` de titlesec ne suffit
  pas ; faute de place, tcolorbox renvoyait la boîte à la page suivante en
  laissant le titre derrière (« Using nobreak failed »). Une section réserve
  désormais 7 lignes, une sous-section 6 (`needspace`), avant son titre.
- **`\headheight` trop court** (`ocots-book`) : 14 pt, quand fancyhdr en
  demandait 14,03 et avertissait à chaque page concernée. Il passe à 15 pt,
  par l'option `headheight` de geometry, qui en tient compte dans la hauteur
  du texte (1 pt de moins).
- **Signets des intertitres de corrigés** (`headings=chapter`) : le `\quad`
  de « Chapitre n  Titre » provoquait un avertissement hyperref par
  intertitre ; le signet reçoit une espace simple (`\texorpdfstring`).

---

## v1.17.0 — 2026-11-29

### Ajouté

- **Intertitres dans les corrigés reportés** (`solutions=end`) :
  `\ocotscollectsolutions[headings=chapter]` fait précéder les corrigés de
  chaque chapitre d'un intertitre « Chapitre n  Titre » (« Annexe A » pour une
  annexe), avec une entrée de table des matières et la marque de l'en-tête de
  page. Utile pour imprimer tous les corrigés d'un polycopié en fin de
  document. Un chapitre sans exercice corrigé n'a pas d'intertitre ; le titre
  court du chapitre est utilisé s'il est donné. L'intertitre est composé par
  `\ocotssolutionheading`, redéfinissable. Sans l'option, rien ne change.
  Non-régression : `examples/variants/solutions-headings.tex` et
  `check-solution-headings.sh`.

### Corrigé

- **Espace entre deux questions** : `question` et `subquestion` posaient
  `\topsep`, mais pas `\partopsep`, que LaTeX ajoute quand la liste s'ouvre
  après un `\par`, c'est-à-dire toujours. L'écart réel valait 6 pt plus le
  `\partopsep` de la classe, avec un étirement en plus. `\partopsep` est
  maintenant nul : l'écart est le `\topsep` voulu (#122).
- **Questions des corrigés reportés** (`solutions=end`) : la boîte qui rejoue
  un corrigé ne remettait pas le compteur des questions à zéro, et la
  numérotation continuait d'un corrigé au suivant (7, 8, puis 9, 10…).
  `\ocotssolutionbox` repart maintenant de 1. Non-régression :
  `examples/variants/solutions-end.tex` et `check-solutions.sh` (#123).

---

## v1.16.0 — 2026-11-25

### Ajouté

- **Famille `corrige` dans `vocabulaire.json`** : `correction` (et ses alias
  `mycorr`, `mycorrection`) quitte la famille `question` pour une famille à part,
  « corrigé d'une question ou d'un exercice » (`boite: false`). Les outils
  distinguent ainsi un corrigé d'une question sans écrire le nom `correction` en
  dur (`ocots-lint`, règle TD8). Le `schema` reste `1` : c'est une famille de
  plus, qu'un outil qui ne la connaît pas lit comme une famille inconnue, sans
  boîte (#101).

### Modifié

- **`\Re` en romain** (module `base`) : `\Re` est redéclaré comme opérateur « Re »,
  comme `\Im`, `\det` et `\ker`. Il ne produit plus le ℜ fraktur de LaTeX, qui
  se retrouvait à côté de « Im » romain (#108). `\mathfrak{R}` redonne le fraktur.

### Corrigé

- **`\textsc` dans `\author` des slides** : la page de titre est en sans-serif
  (`lmss`), qui n'a pas de petites capitales ; LaTeX substituait la forme
  romaine avec `Font shape T1/lmss/m/sc not available`. La substitution est
  maintenant déclarée (`ssub*`) dans `ocots-packages.sty` : même rendu, plus
  d'avertissement, et plus besoin de `{\rmfamily\textsc{…}}` dans les
  documents (#109).

---

## v1.15.0 — 2026-11-25

### Ajouté

- **Logo Toulouse School of Economics** : `institution={tse}` (fichier
  `assets/logos/logo-TSE.png`, rogné, 900 px de large), utilisable seul ou avec
  d'autres établissements, en page de titre comme en en-tête de TD/examen.

---

## v1.14.1 — 2026-11-25

### Corrigé

- **Symbole de fin de boîte répété sur tous les overlays** (slides) : `example`,
  `example*` et `proof` découpés en `\only<k>{…}` ou `\onslide<k->{…}` posaient
  leur □/■ sur chaque diapositive, y compris à la place d'un `\qedhere`
  (marge d'un `align*`). Le support diapositives ne le pose plus que sur la
  dernière diapositive de la boîte, grâce au drapeau `\ifbeamer@anotherslide`
  de beamer : aucune passe de compilation supplémentaire. Le noyau
  (`ocots-env.sty`) n'ajoute que deux crochets vides, `\ocots@qed@open` et
  `\ocots@popqed` : book, td, exam, paper et article sont inchangés. Non-régression :
  `examples/variants/slides-qed-overlay.tex` et `check-qed-overlays.sh`.

---

## v1.14.0 — 2026-11-23

### Ajouté

- **Espacement du sommaire des slides** : `\slidetoc` remplace le `\vfill`
  de beamer entre les sections par un espace fixe (0.5em par défaut) ;
  `\tocsetup{gap=...}` le règle pour la suite du fichier et `\slidetoc[gap=...]`
  ponctuellement.

---

## v1.13.1 — 2026-11-03

### Corrigé

- **Avertissement `already defined` de `\theexample` sous beamer** : le
  compteur `example`, libéré de son alias sur `theorem`, était recréé alors
  que `\theexample` restait défini par beamer — `\@definecounter` avertissait
  « already defined -- not changed » dans le journal des diapositives avant
  que le `\renewcommand` reprenne la main. `\theexample` est libéré avec le
  compteur ; numérotation inchangée.

---

## v1.13.0 — 2026-11-03

### Ajouté

- **Anneau d'avancement autour du numéro de diapositive** : `\slidecounter`
  dessine un arc coloré par-dessus l'anneau gris, de la fraction écoulée du
  document (`\insertpagenumber / \insertdocumentendpage`). Le calcul est
  borné : dernière page inconnue au premier passage, pas de division par
  zéro, progression plafonnée à un tour.

---

## v1.12.0 — 2026-11-03

### Ajouté

- **Sourcil de section au-dessus du titre de diapositive** : un second groupe
  accolade après le titre — `\begin{slide}{Section}{Titre}` — compose la
  section en petit, gris neutre, sur une ligne au-dessus du titre, qui garde
  sa taille. Rappeler la section n'allonge plus la ligne de titre : les
  titres `« Section — sujet »` tenaient difficilement sur une ligne. Un seul
  groupe conserve le rendu historique.

### Corrigé

- **Filet de titre décalé selon les lettres descendantes** : la profondeur de
  la dernière ligne du titre dépendait des lettres (`Q`, `p`, `g`), et le
  filet posé à distance fixe de la boîte se décalait verticalement d'une
  diapositive à l'autre. Un `\strut` normalise désormais cette profondeur.

---

## v1.11.1 — 2026-10-27

Correctif sans effet sur les documents : seul un commentaire change.

### Documentation

- `ocots-compat.sty` dit que `\Acal` garde son sens générique et renvoie à
  `\calset{A}`, pas à `\Reachable`, propre à un concept : les cours de mesure
  l'emploient pour une tribu (#72).

---

## v1.11.0 — 2026-10-07

### Corrigé

- **Titre d'exercice décollé du haut de sa boîte** : le titre d'un exercice
  est attaché au corps (`attach title to upper`) et recevait donc la marge
  haute du corps (`top`), au lieu de celle d'un titre séparé (`toptitle`).
  Avec la forme `bracket` (thème `ocots`), « Exercice : » tombait 3 mm sous
  le bord, alors que « Définition » est au ras. La boîte d'exercice prend
  maintenant `top=toptitle`, quelle que soit la forme : polycopié et
  diapositives. Les définitions, théorèmes, etc. ne changent pas ; les
  exercices de TD et d'examen (style propre) non plus.
- **Exemple en haut de diapositive** (v1.10.0) : un exemple qui ouvre une
  diapositive tombait 6,7 pt plus bas qu'une définition, et l'espace autour
  d'un exemple (`\bigskipamount`) différait de celui des boîtes. Sur les
  diapositives, l'exemple est désormais habillé d'une boîte invisible avec
  les espaces d'une boîte (`\ocotsexampleskip`, par défaut
  `\ocotsboxbeforeskip`) : il se place comme une définition, partout.
  Polycopié, TD et examens inchangés.

---

## v1.10.0 — 2026-10-07

### Changé

- **Espace autour des exemples sur les diapositives** : sous beamer, un
  exemple était composé sans aucun espace, collé au texte qui précède ou à
  l'exemple voisin. Le support diapositives pose désormais `\bigskipamount`
  avant et après (`\ocotsexampleskip`, par `\addvspace` : pas de cumul entre
  deux exemples). Polycopié, TD et examens inchangés (`\ocotsexampleskip`
  vide). Un `\bigskip` posé à la main avant un exemple s'ajoute désormais à
  cet espace : le retirer.

---

## v1.9.0 — 2026-10-06

### Changé

- **Titre de preuve ponctué** : un titre passé à `proof` ou `proofbegin`
  (`\begin{proof}[Idée]`) est désormais suivi d'un point, comme le titre de
  `\newstep`. `\@addpunct` n'en ajoute pas après une ponctuation forte, donc
  un titre déjà ponctué (`[Idée.]`) ne change pas. Le titre par défaut
  (marqueur ▷, ou nom de la preuve du thème `paper`) reste sans point.

---

## v1.8.0 — 2026-10-06

### Ajouté

- **Espacement des points de texte** : `\pointsetup{top=...}` règle l'espace
  supérieur par défaut de `\point`, et l'option ponctuelle `[top=...]` le
  surcharge ; `\newpoint` reste disponible comme alias de compatibilité.

---

## v1.7.1 — 2026-10-05

### Corrigé

- **Énoncé coupé de sa place de réponse** (v1.7.0) : la place était liée à
  la seule dernière ligne de l'énoncé (`\nobreak`). Quand une question
  tombait en bas de page, sa dernière ligne partait avec la place sur la page
  suivante, le reste de l'énoncé restant au-dessus — cas d'un énoncé coupé
  après une formule centrée, dans une boîte d'exercice sécable. Une question
  qui a une place est désormais composée, énoncé et place ensemble, dans un
  bloc insécable ; son espacement de liste est posé hors du bloc, où il se
  fusionne avec celui des questions voisines. `check-answerspace.sh` vérifie
  en plus qu'aucun énoncé n'est coupé (témoin négatif : sans le bloc, deux
  questions coupées).

---

## v1.7.0 — 2026-10-05

### Ajouté

- **Espace de réponse dans un sujet à compléter** (#85) : `\setanswerspace`,
  l'option `answerspace=` d'un `exercise`, l'option `space=` d'une `question`
  ou d'une `subquestion`, et `\answerspace[…]` pour un espace isolé. La place
  n'est posée qu'en `solutions=none`, le sujet distribué ; en `inline` et
  `end`, aucune. Défaut `0pt` : un document qui ne s'en sert pas ne change
  pas. La place est une boîte vide liée à l'énoncé, qui ne tombe pas à une
  coupure de page. Les sujets réglaient jusqu'ici cette place par un
  `\vspace` à la main, posé aussi dans le corrigé. Vérifié par
  `variants/answerspace-{none,inline}` et `check-answerspace.sh`.

---

## v1.6.1 — 2026-10-05

### Corrigé

- **En-tête de partie collé au texte qui précède** : `docpart` (« Partie 1. … »
  dans un sujet d'examen) n'avait que l'espacement d'un théorème et se collait
  à une liste de consignes ou à la fin d'un exercice ; les sujets
  compensaient par un `\bigskip` à la main, contraire à la convention C6.
  `docpart` pose désormais `\addvspace{1.5\bigskipamount}` avant l'en-tête :
  l'espace complète celui qui est déjà posé sans s'y ajouter, donc un sujet
  qui garde son `\bigskip` ne change pas.

---

## v1.6.0 — 2026-10-05

### Ajouté

- **Module `measure` : espaces ℒᵖ et bornes essentielles**
  (ocourses/ocots-latex-template#70). `\Integrable` / `\Integrable{p}`
  compose ℒ / ℒᵖ, avec la même lettre et la même option `calfont` que
  `\ContinuousLinear`, réservé aux applications linéaires continues.
  `\esssup` et `\essinf` sont des opérateurs nommés selon la langue :
  sup ess, inf ess en français, ess sup, ess inf en anglais. Un document qui
  les définissait lui-même par `\DeclareMathOperator` doit retirer sa
  définition.
- **`\resp`**, abréviation localisée « resp. », sur le modèle de `\ie` et
  `\cf` ; la convention C1 d'ocots-conventions la citait déjà.

---

## v1.5.4 — 2026-10-03

### Corrigé

- **Couleur perdue après un saut de page dans une boîte sécable** : une
  `correction` placée dans un `exercise` repassait en noir sur la page
  suivante quand la boîte se coupait. tcolorbox remet la couleur de texte de
  la boîte au début de chaque morceau et écrase le `\color` posé à
  l'intérieur. `ocots-packages.sty` active désormais `use color stack` pour
  toutes les boîtes : la pile de couleurs dédiée de tcolorbox conserve la
  couleur d'une page à l'autre. Vérifié par compilation d'un `exercise` dont la
  correction franchit une page (témoin négatif : noir après la coupure avec
  l'ancien code) ; `make all` vert.

---

## v1.5.3 — 2026-10-01

### Corrigé

- **`\Cref` cassait la compilation**, quel que soit le nombre d'étiquettes
  (`Argument of \ocotsstring has an extra }`). Dans
  `\ocots@result@crefname` (`ocots-env.sty`), l'appel à `\crefname` a un
  effet de bord : cleveref fabrique la variante majuscule en capitalisant le
  premier lexème du nom, ici `\ocotsstring` privé de son argument. Le garde
  de `\Crefname`, évalué après coup, prenait ce nom fabriqué pour un choix du
  document et sautait le bon `\Crefname`. Les deux gardes sont désormais
  évalués avant tout appel ; un `\crefname` ou un `\Crefname` posé par le
  document reste prioritaire. `examples/variants/paper-cleveref{,-fr}.tex`
  testent désormais `\Cref` (une étiquette, plusieurs, familles mêlées),
  vérifiés par `check-crefnames.sh`.

---

## v1.5.2 — 2026-10-01

### Modifié

- **Compatibilité mathématique** : les redirections de `\Acal`, `\Vcal`,
  `\Ical`, `\Ecal`, `\Fcal` dans `ocots-compat.sty` pointent désormais vers
  la macro générique `\calset{}` correspondante (`\calset{A}`, etc.) au lieu
  d'une macro de concept spécifique (`\Reachable`, `\Neighborhoods`,
  `\TimeInterval`, `\MultilinearSpace`, `\AllMaps`). Les alias de tribus
  `\AT`…`\FT` suggèrent également `\calset{}`. Le rendu visuel reste
  identique, mais l'avertissement de dépréciation ne suggère plus un concept
  faux (#72).

---

## v1.5.1 — 2026-09-30

### Corrigé

- **Ancienne syntaxe à clé vide** : `\begin{mydefinition}{Titre}{}` (et
  `mytheorem`, `myproposition`, `mycorollary`, `myconjecture`,
  `myexercisecb<>`) ne pose plus d'étiquette. Elle posait le préfixe seul
  (`def:`, `ex:`…) à chaque boîte : label multiplement défini, que la CI
  des cours refuse désormais (ocourses/agents#41). Le noyau
  (`\begin{theorem}{Titre}{}`) faisait déjà ainsi. Vérifié par
  `make check` sur `variants/compat` (témoin négatif : rouge avec
  l'ancien code).

---

## v1.5.0 — 2026-09-30

### Ajouté

- **`vocabulaire.json` : `ancienne_syntaxe`** (ajout compatible au schéma
  1) — pour les environnements qui acceptent l'ancienne syntaxe
  d'étiquette, sa forme (`{titre}{clé}` ou `<clé>`), le préfixe que le
  template ajoute au label (`thm:`, `def:`, `prop:`, `cor:`, `conj:`,
  `ex:`), et s'il le saute quand la clé le porte déjà. Lu par `ocots-lint`
  pour retrouver le vrai label. Vérifié contre `tex/` (les boîtes étoilées,
  qui ignorent le label, n'en déclarent pas).

---

## v1.4.0 — 2026-09-30

### Corrigé

- **Numérotation des boîtes dans un TD ou un sujet** : les résultats, exemples
  et remarques étaient numérotés « section.numéro ». Un TD n'a en général pas
  de `\section`, et un sujet n'en numérote aucune (`secnumdepth=0`) : ils
  s'affichaient « Remarque 0.1 ». Le support commun TD/examen les numérote
  désormais sans préfixe de section, comme les exercices (« Remarque 1 »).
  Vérifié par `examples/check-td-numbering.sh` (#67).
- **Questions citables** : `question` et `subquestion` incrémentaient leur
  compteur par `\stepcounter`, si bien qu'un `\label` posé dedans renvoyait le
  numéro de l'exercice. Elles passent à `\refstepcounter` : le renvoi rend le
  numéro affiché (« 2.2 », « 2.2.1 » en TD et en examen ; « 2 », « 2.1 » dans le
  polycopié), avec des ancres hyperref uniques. Le compteur `subquestion` est
  désormais remis à zéro par `question` (`\newcounter{subquestion}[question]`)
  (#67).

---

## v1.3.0 — 2026-09-30

### Changé

- **Bas de page du polycopié** (`ocots-carrier-book.sty`) : `\raggedbottom`
  remplace le `\flushbottom` du recto-verso. Aligner tous les bas de page
  étirait l'espace vertical jusqu'à la limite sur les pages difficiles à
  remplir (`Underfull \vbox`, 23 pages sur le poly de mesure et intégration).
  Ces pages se terminent désormais un peu plus haut.

### Corrigé

- **Avertissements à la compilation** d'un document sans `draft`, sans effet
  sur le rendu :
  - `versions` n'avertit plus qu'il redéfinit `comment` (déjà défini par
    `verbatim`), `worknotes` hors `draft`, et `correction` avec
    `solutions=none` : l'environnement est libéré avant `\excludeversion` ;
  - `minitoc` : `caption` et `subcaption` sont chargés avant lui (W0033), et
    l'option `nohints` tait le conseil W0099 sur `titlesec`, sans objet ici
    (les mini-sommaires sont corrects), et le W0024 qui l'accompagne.

---

## v1.2.0 — 2026-09-30

### Ajouté

- **`vocabulaire.json`** (schéma 1) : chaque environnement public avec sa
  famille (boîte ou non), son symbole de fin, ou l'environnement dont il est
  un alias déprécié ; le support que choisit chaque classe. Lu par
  `ocots-lint` au lieu de noms codés en dur. Vérifié contre `tex/` à chaque
  PR (workflow `vocabulaire.yml`) : tout environnement défini est listé, et
  inversement.
- **Annexes dans les diapositives** : `\slideappendix{n}{Titre}`, pendant de
  `\slidechapter` pour une annexe du polycopié. Le numéro s'affiche en lettre
  (« Annexe B » dans le bandeau, sections B.1, boîtes B.1.1). Nouvelle chaîne
  `appendix-label` (« Annexe », « Appendix »).

### Corrigé

- **Numérotation des exemples dans les diapositives** : sans l'option
  `notheorems` de beamer, `example` partageait le compteur des résultats
  (beamer le déclare sur `theorem`, amsthm en fait un alias) — « Exemple 1.1.2 »
  après « Théorème 1.1.1 » au lieu de « Exemple 1.1.1 ». Il reprend son
  compteur propre, comme dans le polycopié, remis à zéro à chaque section (la
  marque d'alias du noyau est effacée avec lui, ce qui supprime aussi
  l'avertissement « Alias counters can not be used in a counter reset »).
  Vérifié par `examples/check-appendix.sh`.

---

## v1.1.0 — 2026-09-28

### Changé

- **Page de titre des diapositives** (`\slidetitlepage`) : un bandeau pleine
  largeur, sans cadre, collé au bord supérieur, remplace la boîte encadrée
  centrée. Il porte le titre, puis « Chapitre N » et le titre du chapitre ;
  auteur, date, logos et contenu optionnel sont centrés dans la moitié
  blanche en dessous. Aucune source de document à modifier.
- **Couleurs `titlebox-*`** des thèmes `ocots`, `legacy` et `paper` : fond
  sombre (indigo, midnight, encre) et texte blanc, pour un bandeau lisible en
  projection. `charter` et `slate` l'étaient déjà.

---

## v1.0.0 — 2026-09-28

Première version taguée. Elle fige l'état du template tel que les cours
l'utilisent aujourd'hui ; auparavant, chaque cours épinglait un commit.

### Contenu

- **Classes** `ocots-book`, `ocots-paper`, `ocots-td`, `ocots-exam`, et le
  support `slides` pour beamer. Une seule API : un énoncé se colle tel quel
  d'un support à l'autre.
- **Trois couches** : le noyau définit les environnements, le support fournit
  la structure, le thème l'apparence.
- **Thèmes** `paper`, `ocots`, `legacy`, `charter`, `slate`, avec leurs
  surcharges `boxform`, `titles`, `mathbox`, `listing`.
- **Options** `lang`, `mode`, `solutions`, `math` (`base`, `analysis`,
  `control`, `measure`), `setfont`, `calfont`, `institution`, `draft`,
  `binding`.
- **Environnements** d'énoncés (résultats, exemples, remarques avec leurs
  compteurs propres, variantes étoilées), exercices et corrigés,
  `chapterintro`, `\newstep`, `\qedhere` dans les preuves et les exemples.
- **Alias v0** dans `ocots-compat.sty`, avec avertissement : un document v0
  compile en changeant deux lignes de préambule.
- **Exemples et harnais** : un document par support et les variantes
  d'options (`examples/`, `make`), avec les contrôles sur le rendu
  `check-qed.sh`, `check-numbering.sh`, `check-crefnames.sh`,
  `check-spacing.sh`.

Dernier changement avant ce tag : couleur de thème `table-stripe` et lignes
alternées des tableaux (#57).
