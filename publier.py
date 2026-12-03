"""
Génère docs_contenu.sql : chargement des fichiers de documentation dans la table API_DOCS.

Usage (depuis le dossier koust-api-docs) :
    python3 publier.py
puis exécuter docs_contenu.sql dans SQL Workshop > SQL Scripts.

Sont publiés : index.html et tous les fichiers *.openapi.yaml du dossier.
"""
from pathlib import Path

DOSSIER = Path(__file__).parent
SORTIE = DOSSIER / "docs_contenu.sql"
MIME = {".html": "text/html", ".yaml": "application/yaml", ".css": "text/css", ".js": "text/javascript"}
TAILLE = 4000                      # caractères par morceau (blocs courts pour SQL Scripts)
DELIMITEURS = "~^|!#@%"            # délimiteurs possibles de q'X...X'


def litteral(texte: str) -> str:
    for d in DELIMITEURS:
        if d + "'" not in texte:
            return f"q'{d}{texte}{d}'"
    raise ValueError("Aucun délimiteur q'' utilisable pour un morceau du fichier")


def bloc(nom: str, mime: str, texte: str) -> str:
    """Un fichier = un bloc qui crée ou vide la ligne, puis un petit bloc par morceau.
    Des blocs courts : SQL Scripts refuse les instructions trop longues."""
    # Découpage sur des fins de ligne : un morceau ne coupe jamais une ligne en deux
    # (SQL Scripts lit le script ligne par ligne).
    morceaux, courant = [], ""
    for ligne in texte.splitlines(keepends=True):
        if courant and len(courant) + len(ligne) > TAILLE:
            morceaux.append(courant)
            courant = ""
        courant += ligne
    if courant:
        morceaux.append(courant)
    for m in morceaux:
        if any(l.strip() == "/" for l in m.splitlines()):
            raise ValueError(f"{nom} : une ligne ne contient que « / », refusée par SQL Scripts")
    lignes = [
        "BEGIN",
        "  MERGE INTO api_docs d",
        f"  USING (SELECT '{nom}' AS nom FROM dual) s ON (d.nom = s.nom)",
        f"  WHEN MATCHED THEN UPDATE SET d.mime = '{mime}', d.texte = EMPTY_CLOB(), d.date_maj = SYSDATE",
        f"  WHEN NOT MATCHED THEN INSERT (nom, mime, texte) VALUES (s.nom, '{mime}', EMPTY_CLOB());",
        "  COMMIT;",
        "END;",
        "/",
        "",
    ]
    for m in morceaux:
        if not m:
            continue
        lit = litteral(m)
        lignes += [
            "DECLARE",
            "  l CLOB;",
            "BEGIN",
            f"  SELECT texte INTO l FROM api_docs WHERE nom = '{nom}' FOR UPDATE;",
            f"  dbms_lob.writeappend(l, LENGTH({lit}), {lit});",
            "  COMMIT;",
            "END;",
            "/",
            "",
        ]
    return "\n".join(lignes)


def main() -> None:
    fichiers = [DOSSIER / "index.html"] + sorted(DOSSIER.glob("*.openapi.yaml"))
    blocs = [f"-- Généré par publier.py - ne pas modifier à la main\n"]
    for f in fichiers:
        if not f.exists():
            print(f"Absent, ignoré : {f.name}")
            continue
        blocs.append(f"-- {f.name}\n" + bloc(f.name.lower(), MIME[f.suffix], f.read_text(encoding="utf-8")))
        print(f"Ajouté : {f.name}")
    SORTIE.write_text("\n".join(blocs), encoding="utf-8")
    print(f"Écrit : {SORTIE.name}")


if __name__ == "__main__":
    main()
