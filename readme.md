### Exercice 1 : 

Vous trouverez dans le dossier "exercice1" le fichier svg pour l'exercice1.

### Exercice 2 : 
ce placer dans le dossier "exercice2" puis : 

lancer le script "shema.sql" pour crée la base (il vas vous demander votre mdp / il faut que mysql soit dans le path) : 
mysql -u root -p < shema.sql

puis "dataset.sql" pour remplir la base : 
mysql -u root -p < dataset.sql

puis "request.sql" pour avoir quelque information : 
mysql -u root -p < request.sql

lancer le script php (il faut php dans le path et l'extension pdo-mysql actif, il ce peut qu'il faille modifier le mdp dans le fichier php) : 
php facturation-report.php