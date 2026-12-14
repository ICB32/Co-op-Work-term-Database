# Co-op Work Term Database
By Ian Barnes, Colby Jacobs, Brian Ellsworth

For CP3520 Databases

# XAMPP Setup
Please make sure you have XAMPP with the Apache, PHP, phpMyAdmin, and MySQL installed.
1. Extract the CoopFinal zip from the v1.0.0 Release to a folder of the same name, then move it to 'C:\xampp\htdocs\'
2. Open XAMPP, Start Apache & MySQL, use PHP 8+ with pdo_mysql & XMLWriter enabled.
3. In your browser, open 'http://localhost/phpmyadmin/' and import the sql/ProjectDDL.sql from the Coopfinal folder into a fresh server. This will create the CoopDB with the tables filled from our previous 'Design and Implementation' submission
4. The dbconnect.php file in the CoopFinal structure uses the Local XAMPP default config for the credentials, (localhost/root/blank) for the Host, Username and Password respectively
5. In your browser open 'http://localhost/CoopFinal/' select a demo account and enter the portal.
6. Example queries are included in 'sql/ProjectDML.sql' DO NOT IMPORT 'ProjectDML.sql' AS PART OF INSTALL.

