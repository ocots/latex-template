"""Tests de .github/scripts/verifier-institutions.

    python3 -m unittest discover -s .github/scripts/tests

`institutions.json` est la source lue par les outils hors LaTeX ; le fichier
`tex/ocots-institutions.def` est la représentation que LaTeX consomme. Les tests
vérifient le cas normal, la régénération et ce que le vérificateur doit refuser.
"""

import importlib.machinery
import importlib.util
import json
import pathlib
import shutil
import subprocess
import sys
import tempfile
import unittest

SCRIPT = pathlib.Path(__file__).resolve().parents[1] / "verifier-institutions"
chargeur = importlib.machinery.SourceFileLoader("verifier_institutions", str(SCRIPT))
spec = importlib.util.spec_from_loader("verifier_institutions", chargeur)
vi = importlib.util.module_from_spec(spec)
chargeur.exec_module(vi)

RACINE = pathlib.Path(__file__).resolve().parents[3]


class Depot(unittest.TestCase):
    def test_institutions_du_depot_conformes(self):
        self.assertEqual(vi.verifier(RACINE), [])

    def test_commande_sort_0_et_resume(self):
        r = subprocess.run([sys.executable, str(SCRIPT)], capture_output=True, text=True)
        self.assertEqual(r.returncode, 0, r.stderr)
        self.assertIn("institutions.json : 5 institutions", r.stdout)
        self.assertIn("tex/ocots-institutions.def à jour", r.stdout)

    def test_toutes_les_institutions_documentees_sont_declarees(self):
        data = json.loads((RACINE / "institutions.json").read_text(encoding="utf-8"))
        self.assertEqual(sorted(data["institutions"]), ["inp", "insa", "n7", "tse", "uftmp"])


class Generation(unittest.TestCase):
    def test_la_generation_enleve_l_extension_et_trie(self):
        data = {"institutions": {
            "zz": {"nom": "Zed", "logo": "assets/logos/logo-Z.png"},
            "aa": {"nom": "A", "logo": "assets/logos/logo-A.jpg"},
        }}
        self.assertEqual(vi.generer(data), "\n".join([
            "% genere depuis institutions.json ; ne pas editer.",
            r"\@namedef{ocots@logo@aa}{logo-A}",
            r"\@namedef{ocots@logo@zz}{logo-Z}",
            "",
        ]))

    def test_le_fichier_genere_du_depot_est_a_jour(self):
        data = json.loads((RACINE / "institutions.json").read_text(encoding="utf-8"))
        attendu = vi.generer(data)
        lu = (RACINE / "tex/ocots-institutions.def").read_text(encoding="utf-8")
        self.assertEqual(lu, attendu)


class Refus(unittest.TestCase):
    def setUp(self):
        self.racine = pathlib.Path(tempfile.mkdtemp(prefix="institutions-test-"))
        self.addCleanup(shutil.rmtree, self.racine, True)
        (self.racine / "assets/logos").mkdir(parents=True)
        (self.racine / "tex").mkdir()
        (self.racine / "assets/logos/logo.png").write_bytes(b"png")
        self.data = {"schema": 1, "institutions": {"aa": {"nom": "A", "logo": "assets/logos/logo.png"}}}

    def ecrire(self, data=None):
        data = self.data if data is None else data
        (self.racine / "institutions.json").write_text(json.dumps(data), encoding="utf-8")
        (self.racine / "tex/ocots-institutions.def").write_text(vi.generer(data), encoding="utf-8")

    def test_cas_minimal_accepte(self):
        self.ecrire()
        self.assertEqual(vi.verifier(self.racine), [])

    def test_schema_inconnu(self):
        self.data["schema"] = 2
        self.ecrire()
        self.assertTrue(any("schéma" in e for e in vi.verifier(self.racine)))

    def test_logo_absent(self):
        self.ecrire()
        (self.racine / "assets/logos/logo.png").unlink()
        self.assertTrue(any("introuvable" in e for e in vi.verifier(self.racine)))

    def test_logo_hors_du_dossier(self):
        self.data["institutions"]["aa"]["logo"] = "../logo.png"
        self.ecrire()
        self.assertTrue(any("assets/logos" in e for e in vi.verifier(self.racine)))

    def test_nom_vide(self):
        self.data["institutions"]["aa"]["nom"] = ""
        self.ecrire()
        self.assertTrue(any("nom" in e for e in vi.verifier(self.racine)))

    def test_identifiant_invalide(self):
        self.data["institutions"]["A!"] = self.data["institutions"].pop("aa")
        self.ecrire()
        self.assertTrue(any("identifiant" in e for e in vi.verifier(self.racine)))

    def test_fichier_genere_obsolete(self):
        self.ecrire()
        (self.racine / "tex/ocots-institutions.def").write_text("% vieux\n", encoding="utf-8")
        self.assertTrue(any("pas à jour" in e for e in vi.verifier(self.racine)))


if __name__ == "__main__":
    unittest.main()
