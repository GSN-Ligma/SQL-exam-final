USE facturation;

-- Insertion des client
INSERT INTO Client (nom, prenom) VALUES ('Doe', 'John');
INSERT INTO Client (nom, prenom) VALUES ('Doe', 'Jane');

-- Insertion des factures de john, id_client : 1
-- Pour le statut : 0 = non payé /  1 = payé
INSERT INTO Facture (id_facture, date_emission, montant, statut, id_client) 
VALUES ('F-900-08', '2022-12-12', 120.5, 0, 1);
INSERT INTO Facture (id_facture, date_emission, montant, statut, id_client) 
VALUES ('F-500-02', '2023-01-13', 90, 1, 1);

-- Insertion des factures de Jane id_client : 2
INSERT INTO Facture (id_facture, date_emission, montant, statut, id_client) 
VALUES ('Z-500-03', '2023-01-01', 1000, 0, 2);
INSERT INTO Facture (id_facture, date_emission, montant, statut, id_client) 
VALUES ('J-400-02', '2023-09-11', 800, 1, 2);
INSERT INTO Facture (id_facture, date_emission, montant, statut, id_client) 
VALUES ('F-434-04', '2022-12-23', 400, 0, 2);
INSERT INTO Facture (id_facture, date_emission, montant, statut, id_client) 
VALUES ('J-333-05', '2023-01-27', 1250, 0, 2);