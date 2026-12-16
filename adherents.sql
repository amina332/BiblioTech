
USE bib;

INSERT INTO adherents
(nom, prenom, email, telephone, date_inscription, statut)
VALUES
('Alami', 'Sara', 'sara@gmail.com', '0612345678', '2025-01-10', 'actif'),
('Bennani', 'Youssef', 'youssef@gmail.com', '0623456789', '2025-02-15', 'actif'),
('Idrissi', 'Salma', 'salma@gmail.com', '0634567890', '2025-03-20', 'actif'),
('Alaoui', 'Omar', 'omar@gmail.com', '0645678901', '2025-04-05', 'suspendu'),
('Tazi', 'Meryem', 'meryem@gmail.com', '0656789012', '2025-05-12', 'actif'),
('Fassi', 'Hamza', 'hamza@gmail.com', '0667890123', '2025-06-18', 'actif'),
('Chraibi', 'Nadia', 'nadia@gmail.com', '0678901234', '2025-07-22', 'suspendu'),
('Amrani', 'Karim', 'karim@gmail.com', '0689012345', '2025-08-09', 'actif'),
('Berrada', 'Imane', 'imane@gmail.com', '0690123456', '2025-09-14', 'actif'),
('Tahiri', 'Mehdi', 'mehdi@gmail.com', '0601234567', '2025-10-25', 'actif');

SELECT * FROM adherents;
SELECT COUNT(*) FROM adherents;
