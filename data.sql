USE bib;

INSERT INTO categories(libelle,description)
VALUES
('Roman', 'Livres de fiction'),
('Science', 'Livres scientifiques'),
('Histoire', 'Livres historiques'),
('Informatique', 'Livres informatiques');
SELECT * FROM categories;

INSERT INTO ouvrages      /*inserer ou ajouter les donnes*/
(titre, auteur, isbn, annee_publication, nombre_exemplaires)
VALUES
('Le Petit Prince', 'Antoine de Saint-Exupery', '9780156012195', 1943, 5),
('Les Miserables', 'Victor Hugo', '9780451419439', 1862, 3),
('L Etranger', 'Albert Camus', '9780679720201', 1942, 4),
('Madame Bovary', 'Gustave Flaubert', '9780140449129', 1857, 2),
('Candide', 'Voltaire', '9782070360024', 1759, 6);
SELECT * FROM ouvrages;