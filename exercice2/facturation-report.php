<?php
// on ce connect à la db : 
$host = 'localhost';
$dbname = 'facturation';
$username = 'root';
// mettez votre mdp mysql : 
$password = '';

// on utilise pdo pour ce connecté à la base :
$pdo = new PDO("mysql:host=$host;dbname=$dbname;charset=utf8", $username, $password);

// on fait les requete pour avoir le même resultat que dans l'énoncer : 
// Nombre total de factures
$stmt1 = $pdo->query("SELECT COUNT(*) FROM Facture");
$total_factures = $stmt1->fetchColumn();

// Nombre de factures impayées (statut = 0)
$stmt2 = $pdo->query("SELECT COUNT(*) FROM Facture WHERE statut = 0");
$factures_impayees = $stmt2->fetchColumn();

// Nombre de factures impayées > 500
$stmt3 = $pdo->query("SELECT COUNT(*) FROM Facture WHERE statut = 0 AND montant > 500");
$impayees_sup_500 = $stmt3->fetchColumn();

// Montant total impayé
$stmt4 = $pdo->query("SELECT SUM(montant) FROM Facture WHERE statut = 0");
$montant_total_impaye = $stmt4->fetchColumn();


$date_generation = date('d/m/y'); 

// Formatage pour avoir uniquement 2 chiffre après la virgule : 
$montant_formate = number_format($montant_total_impaye, 2, '.', '');

// 4. Affichage du rapport dans la console (stdout)
echo "Facturation - Rapport généré le $date_generation\n";
echo "- Nombre total de factures : $total_factures\n";
echo "- Nombre de factures impayées : $factures_impayees\n";
echo "- Nombre de factures impayées > 500 : $impayees_sup_500\n";
echo "- Montant total impayé : $montant_formate EUROS\n";

?>