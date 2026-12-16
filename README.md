# Adatabase

Base de données PostgreSQL d'une **ressourcerie** : une association qui reçoit des objets déposés par ses adhérent·e·s, les répare pendant des ateliers animés par des bénévoles, les revend dans sa boutique ou les envoie au recyclage.

Projet réalisé à Ada Tech School (Bloc 1, semaine 11).

## Ce que la base permet de suivre

- les **adhérent·e·s** et leurs **dépôts** d'objets (sur place ou à domicile) ;
- les **objets** : catégorie, état, poids ;
- les **ateliers** de réparation, animés par un·e **bénévole**, et la **participation** des adhérent·e·s (présent·e ou non) ;
- les **réparations** : objet, atelier, réparateur·rice, statut, durée ;
- la **boutique** (mise en rayon et sortie) et les **ventes** ;
- le **recyclage** : pièces détachées ou déchetterie.

## Technologies

- PostgreSQL 16, lancé dans un conteneur Docker
- `psql` pour exécuter les scripts

## Structure du dépôt

| Fichier | Rôle |
| --- | --- |
| `docker-compose.yml` | lance PostgreSQL (service `db`, base `adatabase`) |
| `migration_up.sql` | crée les 7 types enum et les 10 tables |
| `migration_down.sql` | supprime les tables puis les types |
| `seed.sql` | insère des données de test fictives |
| `queries.sql` | les 10 requêtes demandées, commentées |
| `conception/` | schéma entité-association, arbre de dépendances, schéma relationnel, dictionnaire de données, choix de modélisation |

## Lancer le projet

Prérequis : Docker Desktop ouvert.

```bash
# 1. Démarrer PostgreSQL
docker compose up -d

# 2. Partir d'une base vide, créer les tables, insérer les données
docker compose exec -T db psql -U ada -d adatabase < migration_down.sql
docker compose exec -T db psql -U ada -d adatabase < migration_up.sql
docker compose exec -T db psql -U ada -d adatabase < seed.sql

# 3. Exécuter les requêtes
docker compose exec -T db psql -U ada -d adatabase < queries.sql
```

Pour explorer la base à la main :

```bash
docker compose exec db psql -U ada -d adatabase
```

Puis `\dt` (les tables), `\d nom_table` (les colonnes), `\dT+` (les enums), `\q` (quitter).

### Rejouabilité

Les migrations peuvent être relancées sans erreur : `down` → `up` → `down` → `up`. Les `NOTICE … does not exist, skipping` affichés par `down` sur une base vide sont normaux (`IF EXISTS`).

## Modélisation

![Schéma entité-association](conception/Adatabase_schemaEA.png)

![Arbre de dépendances](conception/Adatabase_dependances.png)

Ordre de création des tables (chaque table ne pointe que vers des tables créées avant elle) :

`adherent`, `benevole` → `depose`, `atelier` → `objet` → `reparation`, `boutique`, `vente`, `participation`, `recyclage`

L'ordre de suppression est l'inverse.

### Choix de modélisation

- Un·e adhérent·e peut déposer des objets, acheter, ou participer aux ateliers. Seul·e·s les adhérent·e·s et les bénévoles participent aux ateliers.
- Un dépôt regroupe un ou plusieurs objets : c'est l'objet qui pointe vers son dépôt (`objet.depose_id`).
- Un atelier est animé par un·e seul·e bénévole ; la personne qui répare est enregistrée dans `reparation.reparateur`.
- La présence aux ateliers est enregistrée pour chaque participant·e (`participation.present`).
- Un objet sorti du rayon sans être vendu garde sa date de sortie (`boutique.date_sortie`).
- Les valeurs à liste fermée (catégorie, état, mode de paiement, statut…) sont des enums.

Détails dans `conception/decisions.md` et le dictionnaire de données.

## Les 10 questions (`queries.sql`)

1. Combien d'objets avons-nous reçus le mois dernier, et quel poids total ?
2. Quels objets sont actuellement en rayon, et depuis combien de temps ?
3. Quelle catégorie se vend le mieux ? Laquelle rapporte le plus ?
4. Combien d'heures de bénévolat ont été consacrées à la réparation cette année ?
5. Quel est le taux de réussite des réparations, par bénévole et globalement ?
6. Quelles personnes nous ont fait plus de trois dépôts ?
7. Quel poids total avons-nous détourné de la déchetterie ?
8. Quel est le taux de présence réelle sur nos ateliers ?
9. Quels bénévoles ont la compétence « électricité » ?
10. Quels objets sont en rayon depuis plus de six mois et devraient être sortis ?

## Ce que j'ai appris

- Concevoir une base : schéma entité-association, cardinalités, règles de passage, dictionnaire de données.
- `CREATE TABLE`, clés primaires et étrangères, `UNIQUE`, `NOT NULL`, types enum.
- Écrire des migrations rejouables et un seed cohérent.
- Requêtes avec jointures, `GROUP BY`, `HAVING`, `COUNT(*) FILTER (WHERE …)`, `COALESCE`, `CURRENT_DATE`, `INTERVAL`.
- Lancer PostgreSQL avec Docker et travailler dans `psql`.

## Pistes d'amélioration

- Calculer les compteurs (`nb_depots`, `nb_objets`, `nb_inscrits`, `nb_presences`) avec `COUNT` plutôt que de les stocker.
- Permettre plusieurs compétences par bénévole (table d'association `benevole_competence`).
- Remplacer le `CASCADE` de `migration_down.sql` par l'ordre inverse seul.

## Données personnelles

Toutes les données du seed sont fictives. Une vraie ressourcerie devrait respecter le RGPD : ne collecter que les informations nécessaires, limiter leur durée de conservation et ne pas les utiliser à d'autres fins.

## Usage de l'IA

Chaque commit indique la part de l'IA avec une ligne `IA: 0` à `IA: 3` (grille d'Ada Tech School). L'IA a surtout servi à expliquer des messages d'erreur et des notions ; le `seed.sql` et ce README ont été en grande partie rédigés avec elle.
