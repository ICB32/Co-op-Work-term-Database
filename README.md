# Co-op Work Term Database
By Ian Barnes, Colby Jacobs, Brian Ellsworth

For CP3520 Databases

#XAMPP Setup
Please make sure you have XAMPP with the Apache, phpMyadmin, and MySql installed.
1. Extract the CoopFinal folder to 'C:\xampp\htdocs\'
2. Open XAMPP, Start Apache & MySQL, use PHP 8+ with pdo_mysql & XMLWriter enabled.
3. In your browser, open 'http://localhost/phpmyadmin/' and import the sql/ProjectDDL.sql from the coopfinal folder into a fresh server. this will create the CoopDB with the tables filled from our previous 'Design and Implemntation' submission
4. The dbconnect.php final in the CoopFinal structure uses the Local XAMPP defualt config for the credentials, (localhost/root/blank) for the Host, Username and Password respectively
5. In your browser open 'http://Localhost/CoopFinal/' select a demo account and enter the portal.
6. Example queries are included in sql/ProjectDML.sql' DO NOT IMPORT 'ProjectDML.sql' AS PART OF INSTALL.

#Demo Walkthrough
- For Employer Barnes Tech: Create a new posting for semester, location, type, wage and, number of openings, starts pending
- For Coordinator John Doe: approve it under Posting approvals (or reject a different posting).
- For 
