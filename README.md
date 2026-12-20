 BiblioTech

 Présentation du projet

BiblioTech est un projet de conception et d'implémentation d'une base de données relationnelle pour une médiathèque.

Une médiathèque gère ses adhérents, ses ouvrages et ses prêts dans des cahiers et des tableurs. Le responsable souhaite disposer d'une base de données unique, fiable et interrogeable, qui servira de socle à une future application web.

 Objectifs du projet

- Concevoir une base de données relationnelle.
- Gérer les adhérents et leurs inscriptions.
- Gérer les ouvrages et leurs catégories.
- Enregistrer et suivre les prêts.
- Garantir l'intégrité et la cohérence des données.
- Réaliser des requêtes SQL pour répondre aux besoins du responsable.

 Technologies utilisées

- **MySQL 8.0** : système de gestion de base de données.
- **SQL** : création, manipulation et interrogation des données.
- **Visual Studio Code** : éditeur de code.
- **Git et GitHub** : gestion de versions et hébergement du projet.

 Modèle de données

La base de données `bib` contient cinq tables :

| Table | Description |
|---|---|
| `adherents` | Informations sur les adhérents. |
| `ouvrages` | Informations sur les ouvrages. |
| `categories` | Catégories des ouvrages. |
| `prets` | Informations sur les prêts. |
| `ouvrage_categorie` | Association entre les ouvrages et les catégories. |

 Diagramme de la base de données

Le diagramme ci-dessous présente les différentes tables ainsi que leurs relations.

![Diagramme de la base de données BiblioTech](img/image.png)

 Structure du projet

```text
BiblioTech/
│
├── .vscode/
│
├── img/
│   └── image.png
│
├── adherents.sql
├── data.sql
├── image.png
├── journal_tests.md
├── prets.sql
├── queries.sql
├── README.md
├── schema.sql
└── test.sql
```

 Installation et configuration

 1. Cloner le projet

```bash
git clone https://github.com/amina332/BiblioTech.git
```

 2. Accéder au dossier

```bash
cd BiblioTech
```

 3. Créer la base de données

```bash
mysql -u root -p < schema.sql
```

**Attention :** le fichier `schema.sql` contient une commande qui supprime et recrée la base de données `bib`. Son exécution supprime les données existantes.

 4. Insérer les données

```bash
mysql -u root -p bib < data.sql
```

Puis exécuter les scripts complémentaires selon leur contenu :

```bash
mysql -u root -p bib < adherents.sql
mysql -u root -p bib < prets.sql
```

 Requêtes SQL

Le fichier `queries.sql` contient les requêtes permettant de répondre aux besoins du responsable de la médiathèque.

Ces requêtes permettent notamment de :

- Consulter les ouvrages et les adhérents.
- Afficher les prêts les plus récents.
- Identifier les prêts en retard.
- Consulter les prêts retournés.
- Trouver les ouvrages jamais empruntés.
- Compter les prêts par adhérent.
- Utiliser les