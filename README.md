# Documentation des API Koust (Swagger UI)

Une page unique, avec un menu en haut pour choisir l'API :

- **API v1 – Integration** (`/public_api/`) : caisses, logiciels partenaires, outils internes. Un client par établissement.
- **API v2 – Personal access** (`/v2/`) : une personne et son assistant IA. Un client par utilisateur, périmètre selon ses droits.

## Contenu du dossier

| Fichier | Rôle |
|---|---|
| `index.html` | Page Swagger UI (bibliothèque chargée depuis cdnjs, version 5.17.14) |
| `koust_api_v2.openapi.yaml` | Description de l'API v2, à jour |
| `koust_api_v1.openapi.yaml` | Description de l'API v1 (intégration), à jour |
| `publier.py` | Génère `docs_contenu.sql` à partir des fichiers du dossier |
| `docs_contenu.sql` | Script de chargement (généré, ne pas modifier à la main) |

## Hébergement

La documentation est servie par ORDS, sur le même domaine que l'API :

**https://koustapp.com/ords/rest/docs/index.html**

- table `API_DOCS` (un fichier par ligne) et module ORDS public `koust.docs` (`/docs/`), créés par `16_docs_api.sql` ;
- même domaine que l'API : le bouton « Try it out » fonctionne sans configuration CORS ;
- adresse stable, à mettre en lien depuis le site WordPress (« Documentation API »).

Mise en place (une fois) : exécuter `16_docs_api.sql`, puis `docs_contenu.sql`, dans SQL Workshop > SQL Scripts.

## Publier une mise à jour

1. Modifier le YAML (ou `index.html`) dans le dépôt.
2. `python3 publier.py` (régénère `docs_contenu.sql`).
3. Exécuter `docs_contenu.sql` dans SQL Workshop > SQL Scripts.
4. Recharger la page (cache de 5 minutes côté navigateur).

Tester une modification en local avant de la publier :

```bash
cd koust-api-docs && python3 -m http.server 8080
# puis ouvrir http://localhost:8080
```

(Ouvrir `index.html` directement depuis le disque ne fonctionne pas : le navigateur bloque le chargement des fichiers YAML.)

## Origine de la documentation v1

`koust_api_v1.openapi.yaml` réunit les trois fichiers Stoplight (Authentication, Koust Public API, Koust POS) en une seule description, avec ces changements :

- `POST /oauth/token` ajouté et présenté comme méthode recommandée ; `get_access_token` et `refresh_token` marqués « previous method » (dépréciés, toujours fonctionnels) ;
- `ids` et `modified_since` documentés sur `ingredients` et `recipes`, avec `updated_at`, `server_time`, `deleted` et la méthode de synchronisation ;
- `PUT /pos/catalog` retiré : documenté dans Stoplight mais jamais implémenté (aucun handler) ;
- adresse du jeton corrigée (`auth.koustapp.com` → `koustapp.com/ords/rest/oauth/token`) ;
- corrections de format pour respecter OpenAPI 3.0 (types multiples, listes vides, paramètre en double sur `/productions/{id}`).

**Stoplight n'est plus la source** : les fichiers YAML de ce dossier le sont. Ne plus modifier la documentation dans Stoplight, puis résilier l'abonnement s'il est payant.

## Qui met à jour, et quand

Règle simple : **un endpoint ajouté ou modifié = son YAML modifié en même temps**, par le développeur qui fait la modification, dans le même commit du dépôt `koust-schema`. La publication (`publier.py` puis `docs_contenu.sql`) fait partie de la mise en production de l'endpoint.

Avant de publier, vérifier que le fichier est valide :

```bash
pip install openapi-spec-validator
python3 -c "from openapi_spec_validator import validate; from openapi_spec_validator.readers import read_from_filename; d,_=read_from_filename('koust_api_v1.openapi.yaml'); validate(d); print('OK')"
```

(idem pour `koust_api_v2.openapi.yaml`). Un fichier invalide s'affiche mal ou pas du tout dans la page.

Pour écrire ou modifier la description d'un endpoint, on peut demander à Claude : lui donner la source du handler et la partie du YAML concernée, et lui demander de la mettre à jour.

Pour s'authentifier dans la page, le plus simple est de coller un jeton obtenu par `/oauth/token` (bouton **Authorize**, schéma `bearerToken`).

## Règles de rédaction

- Documentation en anglais, comme l'existant.
- Chaque endpoint : un résumé court, une description qui dit comment **interpréter** la réponse (pas seulement ce qu'elle contient), les paramètres avec leurs valeurs par défaut, et les erreurs possibles (400, 401, 403).
- Ne jamais mettre de vrais identifiants ou secrets dans les exemples.
