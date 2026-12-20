# BiblioTech — Gestion d'une médiathèque

## 1. Présentation du projet

BiblioTech est un projet de conception et d'implémentation d'une base de données relationnelle pour une médiathèque.

L'objectif est de centraliser et de sécuriser la gestion des adhérents, des ouvrages, des catégories et des prêts.

La base de données servira de socle à une future application web destinée aux bibliothécaires et au responsable de la médiathèque.

## 2. Objectifs

- Gérer les informations des adhérents.
- Enregistrer les ouvrages et leurs catégories.
- Enregistrer les prêts et les retours.
- Identifier les prêts en retard.
- Consulter les ouvrages jamais empruntés.
- Produire des statistiques sur les prêts.
- Garantir la cohérence et l'intégrité des données.

## 3. Technologies utilisées

- **SGBD :** MySQL 8.0
- **Langage :** SQL
- **Éditeur de code :** Visual Studio Code
- **Versionnement :** Git et GitHub
- **Modélisation :** ERD

## 4. Modèle de données

La base de données contient cinq tables principales :

| Table | Description |
|---|---|
| `adherents` | Informations des adhérents |
| `ouvrages` | Informations des livres |
| `categories` | Catégories des ouvrages |
| `prets` | Informations des prêts et des retours |
| `ouvrage_categorie` | Table pivot entre les ouvrages et les catégories |

### Relations entre les tables

- Un adhérent peut effectuer plusieurs prêts (1:N).
- Un ouvrage peut être concerné par plusieurs prêts (1:N).
- Un ouvrage peut appartenir à plusieurs catégories et une catégorie peut contenir plusieurs ouvrages (N:N).
- La table `ouvrage_categorie` permet de gérer la relation N:N.

## 5. Structure du projet

```text
BiblioTech/
│
├── schema.sql
├── data.sql
├── prets.sql
├── queries.sql
├── test.sql
├── journal_tests.md
├── README.md
└── ...
```

## 6. Installation et création de la base de données

### Prérequis

- Installer MySQL 8.0.
- Installer Git.
- Installer Visual Studio Code.

### Étape 1 : Cloner le dépôt

```bash
git clone https://github.com/amina332/BiblioTech.git
```

Accéder au dossier :

```bash
cd BiblioTech
```

### Étape 2 : Se connecter à MySQL

```bash
mysql -u root -p
```

### Étape 3 : Créer la structure de la base

Depuis le terminal Git Bash, dans le dossier du projet :

```bash
mysql -u root -p < schema.sql
```

**Attention :** le script `schema.sql` commence par supprimer puis recréer la base `bib`. Cette commande efface les données existantes de cette base.

### Étape 4 : Insérer les données

Exécuter les scripts d'insertion dans cet ordre :

```bash
mysql -u root -p bib < data.sql
mysql -u root -p bib < prets.sql
```

Ces scripts permettent d'alimenter la base avec des données de test.

## 7. Exécution des requêtes SQL

Pour consulter les données et les statistiques, exécuter :

```bash
mysql -u root -p bib < queries.sql
```

Le fichier `queries.sql` contient notamment des requêtes utilisant :

- SELECT, WHERE, ORDER BY et LIMIT.
- INNER JOIN et LEFT JOIN.
- COUNT et GROUP BY.
- HAVING.

Ces requêtes permettent de répondre aux besoins des bibliothécaires et du responsable.

## 8. Contraintes et intégrité des données

Plusieurs contraintes sont mises en place pour garantir la fiabilité de la base :

- PRIMARY KEY : identifier chaque enregistrement.
- FOREIGN KEY : relier les tables.
- NOT NULL : rendre certaines informations obligatoires.
- UNIQUE : empêcher les doublons d'emails et d'ISBN.
- DEFAULT : définir des valeurs automatiques.
- CHECK : contrôler la validité des valeurs.
- ON DELETE RESTRICT : empêcher la suppression d'un adhérent ayant encore des prêts.
- ON DELETE CASCADE : supprimer automatiquement les associations dans la table pivot lorsqu'un ouvrage ou une catégorie est supprimé.

## 9. Tests manuels

Les tests manuels permettent de vérifier le bon fonctionnement des contraintes et des règles d'intégrité.

Les vérifications comprennent :

- L'unicité des emails et des ISBN.
- Le comportement de la suppression d'un adhérent.
- Les valeurs par défaut.
- Les contraintes CHECK.
- Les tentatives d'insertion de données invalides.

Les résultats et les messages d'erreur obtenus sont consignés dans `journal_tests.md`.

## 10. Versionnement

Le projet est versionné avec Git et hébergé sur GitHub.

Dépôt GitHub :  
https://github.com/amina332/BiblioTech

Des commits réguliers permettent de suivre l'évolution du projet et de conserver l'historique des modifications.

## 11. Résultat attendu

À la fin du projet, la base de données BiblioTech doit permettre de gérer les adhérents, les ouvrages, les catégories et les prêts de manière centralisée, cohérente et fiable.

Elle constitue la base de données de la future application web de gestion de la médiathèque.

## 12.capture d ecraan du shema
![capture](image.png)

![Diagramme de la base de données BiblioTech](img/image.png)