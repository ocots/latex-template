"""Tests de .github/scripts/verifier-couleurs.

    python3 -m unittest discover -s .github/scripts/tests

Les tests n'utilisent pas le réseau : les jetons sont un extrait écrit ici, avec
les couleurs actuelles. La CI compare le thème au vrai fichier de design-tokens.
"""

import importlib.machinery
import importlib.util
import pathlib
import subprocess
import sys
import tempfile
import tomllib
import unittest

SCRIPT = pathlib.Path(__file__).resolve().parents[1] / "verifier-couleurs"
chargeur = importlib.machinery.SourceFileLoader("verifier_couleurs", str(SCRIPT))
spec = importlib.util.spec_from_loader("verifier_couleurs", chargeur)
vc = importlib.util.module_from_spec(spec)
chargeur.exec_module(vc)

RACINE = pathlib.Path(__file__).resolve().parents[3]
THEME = (RACINE / vc.THEME).read_text(encoding="utf-8")

JETONS = """
[palette.light]
indigo = "#2e4272"
terra = "#a03b2c"
pine = "#2c6e58"
plum = "#6b3a6b"
teal = "#1f6f78"
ochre = "#8a5a17"
[roles]
definition = "indigo"
theorem = "terra"
proposition = "pine"
conjecture = "plum"
exercise = "teal"
solution = "ochre"
[components]
box-definition = "definition"
box-theorem = "theorem"
box-proposition = "proposition"
box-conjecture = "conjecture"
box-exercise = "exercise"
box-solution = "solution"
"""


def comparer(theme=THEME, jetons=JETONS):
    return vc.comparer(theme, tomllib.loads(jetons))


class Comparaison(unittest.TestCase):
    def test_le_theme_du_depot_a_les_couleurs_des_jetons(self):
        self.assertEqual(comparer(), [])

    def test_une_couleur_changee_dans_les_jetons_est_refusee(self):
        self.assertEqual(comparer(jetons=JETONS.replace("#1f6f78", "#1f6f79")),
                         ["key-exercise : #1f6f78 dans le thème, #1f6f79 dans design-tokens"])

    def test_une_couleur_changee_dans_le_theme_est_refusee(self):
        self.assertIn("2E4272", THEME)
        self.assertEqual(comparer(theme=THEME.replace("2E4272", "000000")),
                         ["key-definition : #000000 dans le thème, #2e4272 dans design-tokens"])

    def test_un_role_qui_change_de_couleur_est_refuse(self):
        self.assertEqual(comparer(jetons=JETONS.replace('theorem = "terra"', 'theorem = "plum"')),
                         ["key-theorem : #a03b2c dans le thème, #6b3a6b dans design-tokens"])

    def test_une_couleur_absente_du_theme_est_refusee(self):
        theme = THEME.replace(r"\ocotssetcolor{key-solution}", r"\ocotssetcolor{autre}")
        self.assertEqual(comparer(theme=theme), [f"key-solution : couleur introuvable dans {vc.THEME}"])

    def test_une_couleur_absente_des_jetons_est_refusee(self):
        self.assertEqual(comparer(jetons=JETONS.replace('plum = "#6b3a6b"', "")),
                         ["box-conjecture : couleur introuvable dans design-tokens"])


class Commande(unittest.TestCase):
    def lancer(self, *args):
        return subprocess.run([sys.executable, str(SCRIPT), *args], capture_output=True, text=True)

    def test_jetons_conformes(self):
        with tempfile.TemporaryDirectory() as d:
            f = pathlib.Path(d) / "tokens.toml"
            f.write_text(JETONS, encoding="utf-8")
            r = self.lancer(str(f))
        self.assertEqual((r.returncode, r.stderr), (0, ""))
        self.assertIn("6 couleurs", r.stdout)

    def test_fichier_absent_ou_illisible(self):
        with tempfile.TemporaryDirectory() as d:
            absent = self.lancer(str(pathlib.Path(d) / "absent.toml"))
            f = pathlib.Path(d) / "tokens.toml"
            f.write_text("[palette", encoding="utf-8")
            illisible = self.lancer(str(f))
        for r in (absent, illisible):
            self.assertEqual(r.returncode, 1)
            self.assertIn("lecture impossible", r.stderr)

    def test_sans_argument(self):
        self.assertEqual(self.lancer().returncode, 2)


if __name__ == "__main__":
    unittest.main()
