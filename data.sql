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
('Candide', 'Voltaire', '9782070360024', 1759, 6),
('Harry Potter', 'J.K. Rowling', '9780747532699', 1997, 6),
('Le Rouge et le Noir', 'Stendhal', '9780140447648', 1830, 4),
('Germinal', 'Emile Zola', '9782070413119', 1885, 5),
('L Alchimiste', 'Paulo Coelho', '9780061122415', 1988, 8),
('Notre-Dame de Paris', 'Victor Hugo', '9780140443530', 1831, 3),
('Le Dernier Jour d un condamne', 'Victor Hugo', '9782070412396', 1829, 4),
('Une vie', 'Guy de Maupassant', '9782253004226', 1883, 6),
('Le Horla', 'Guy de Maupassant', '9782253004363', 1887, 5),
('L Art de la guerre', 'Sun Tzu', '9781590302255', 500, 3),
('Les Fleurs du mal', 'Charles Baudelaire', '9782253004356', 1857, 4),
('Dom Juan', 'Moliere', '9782070412013', 1665, 2),
('Le Pere Goriot', 'Honore de Balzac', '9782070412006', 1835, 5),
('Bel-Ami', 'Guy de Maupassant', '9782070412020', 1885, 6),
('La Peste', 'Albert Camus', '9782070360420', 1947, 7),
('Voyage au centre de la Terre', 'Jules Verne', '9782070360421', 1864, 4);

SELECT * FROM ouvrages;

