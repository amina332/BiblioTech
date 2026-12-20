Journal des tests manuels — BiblioTech

1 Vérification de l'unicité de l'email

Objectif : Vérifier qu'un même email ne peut pas être utilisé par deux adhérents.

Commande SQL :
```sql
INSERT INTO adherents (nom, prenom, email)
VALUES ('Test', 'Email', 'sara@gmail.com');
```

Résultat obtenu :
```text
ERROR 1062 (23000): Duplicate entry 'sara@gmail.com' for key 'adherents.email'
```

Statut : Réussi — la contrainte UNIQUE fonctionne.

2 Vérification de l'unicité de l'ISBN

Objectif : Vérifier qu'un ISBN ne peut pas être attribué à plusieurs ouvrages.

Commande SQL :
```sql
INSERT INTO ouvrages (titre, auteur, isbn)
VALUES ('Livre Test', 'Auteur Test', '9782070360024');
```

Résultat obtenu :
```text
ERROR 1062 (23000): Duplicate entry '9782070360024' for key 'ouvrages.isbn'
```

Statut : Réussi — la contrainte UNIQUE fonctionne.

3 Test de suppression d'un adhérent

Objectif : Vérifier le comportement de la suppression d'un adhérent qui possède des prêts.

Commande SQL :
```sql
DELETE FROM adherents WHERE id_adherents = 1;
```

Résultat obtenu :
```text
ERROR 1451 (23000): Cannot delete or update a parent row:
a foreign key constraint fails
```

Statut : Réussi — ON DELETE RESTRICT empêche la suppression d'un adhérent ayant des prêts associés.

4 Vérification des valeurs par défaut

Objectif : Vérifier que MySQL applique automatiquement les valeurs par défaut.

Test sur les adhérents :
```sql
INSERT INTO adherents (nom, prenom, email)
VALUES ('Test', 'Default', 'test.default@gmail.com');
```

Résultat obtenu :
- date_inscription : date du jour.
- statut : actif.

Test sur les ouvrages :
```sql
INSERT INTO ouvrages (titre, auteur, isbn)
VALUES ('Livre Default', 'Auteur Test', 'ISBN-TEST-001');
```

Résultat obtenu :
- nombre_exemplaires : 0.

Statut : Réussi — les valeurs par défaut fonctionnent.

5 Test de la contrainte CHECK sur le statut

Objectif : Empêcher l'insertion d'un statut non autorisé.

Commande SQL :
```sql
INSERT INTO adherents (nom, prenom, email, statut)
VALUES ('Test', 'Check', 'test.check@gmail.com', 'inconnu');
```

Résultat obtenu :
```text
ERROR 3819 (HY000): Check constraint 'adherents_chk_1' is violated.
```

Statut : Réussi — seuls les statuts actif et suspendu sont autorisés.

6 Test de la contrainte CHECK sur le nombre d'exemplaires

Objectif : Empêcher l'insertion d'un nombre d'exemplaires négatif.

Commande SQL :
```sql
INSERT INTO ouvrages (titre, auteur, isbn, nombre_exemplaires)
VALUES ('Livre Invalide', 'Auteur Test', 'ISBN-NEG-001', -1);
```

Résultat obtenu :
```text
ERROR 3819 (HY000): Check constraint 'ouvrages_chk_1' is violated.
```

**Statut :** Réussi — le nombre d'exemplaires doit être supérieur ou égal à zéro.

 Conclusion

Les tests manuels confirment le bon fonctionnement des contraintes d'intégrité de la base de données BiblioTech : UNIQUE, DEFAULT, CHECK et ON DELETE RESTRICT.