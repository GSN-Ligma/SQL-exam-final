USE facturation;

-- On filtre sur le statut (0 = impayé comme dis avant) et on prend tout
SELECT * FROM Facture 
WHERE statut = 0;

-- les factures impayées > 500 
-- On utilise AND pour avoir 2 condition (ici statut 0 + montant > 500)
SELECT * FROM Facture 
WHERE statut = 0 AND montant > 500;

-- factures de 2022
-- on utilise la fonction "YEAR" qui renvoie l'année de la date, et on prend uniquement 2022
SELECT * FROM Facture 
WHERE YEAR(date_emission) = 2022;

-- factures impayées de 2023
-- On utilise and pour avoir 2 condition, et la fonction YEAR en même temp :
SELECT * FROM Facture 
WHERE statut = 0 AND YEAR(date_emission) = 2023;