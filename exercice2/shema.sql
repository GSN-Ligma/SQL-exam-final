-- rende le script rejouable : 
DROP DATABASE IF EXISTS facturation;

CREATE DATABASE facturation;
USE facturation;

CREATE TABLE Client (
    id_client INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(50),
    prenom VARCHAR(50)
);

CREATE TABLE Facture (
    id_facture VARCHAR(50) PRIMARY KEY,
    date_emission DATE,
    montant DECIMAL(10,2),
    statut INT,
    id_client INT,
    FOREIGN KEY (id_client) REFERENCES Client(id_client)
);