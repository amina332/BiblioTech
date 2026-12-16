DROP DATABASE IF EXISTS BIB;
CREATE DATABASE bib;

USE bib;

DROP TABLE IF EXISTS ouvrage_categorie;
DROP TABLE IF EXISTS prets;
DROP TABLE IF EXISTS ouvrages;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS adherents;

CREATE TABLE categories (
    id_categories INT AUTO_INCREMENT,
    libelle VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    PRIMARY KEY (id_categories)

);

CREATE TABLE adherents (
    id_adherents INT AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    telephone VARCHAR(20),
    date_inscription DATE NOT NULL DEFAULT (CURRENT_DATE),
    statut VARCHAR(20) NOT NULL DEFAULT 'actif',
    PRIMARY KEY (id_adherents),
    CHECK (statut IN ('actif', 'suspendu'))

);



CREATE TABLE ouvrages (
    id_ouvrages INT AUTO_INCREMENT,    /*donner un nv id automatiquement*/
    titre VARCHAR(255) NOT NULL,
    auteur VARCHAR(150) NOT NULL,
    isbn VARCHAR(20) NOT NULL UNIQUE,
    annee_publication SMALLINT,
    nombre_exemplaires INT NOT NULL DEFAULT 0,     /* si il n y a rien affiche  0 auto*/
    PRIMARY KEY (id_ouvrages),
    CHECK (nombre_exemplaires >= 0)

);

CREATE TABLE prets (
    id_prets INT AUTO_INCREMENT,
    date_sortie DATE NOT NULL,
    date_retour_prevue DATE NOT NULL,
    date_retour_reelle DATE,
    id_adherents INT NOT NULL,
    id_ouvrages INT NOT NULL,
    PRIMARY KEY (id_prets),
    FOREIGN KEY (id_adherents)
    REFERENCES adherents(id_adherents)
    ON DELETE RESTRICT,
    FOREIGN KEY (id_ouvrages)
    REFERENCES ouvrages(id_ouvrages)
    ON DELETE RESTRICT,
    CHECK (date_retour_prevue >= date_sortie),
    CHECK (date_retour_reelle IS NULL OR date_retour_reelle >= date_sortie)

);

CREATE TABLE ouvrage_categorie (
    id_ouvrages INT NOT NULL,
    id_categories INT NOT NULL,
    PRIMARY KEY (id_ouvrages, id_categories),
    FOREIGN KEY (id_ouvrages)
    REFERENCES ouvrages(id_ouvrages)   /*lier avec la table*/
    ON DELETE CASCADE,
    FOREIGN KEY (id_categories)
    REFERENCES categories(id_categories)
    ON DELETE CASCADE

);
