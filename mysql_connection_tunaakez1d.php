<?php
/**
 * MySQL Database Connection Script
 * This script demonstrates how to connect to a MySQL database using PDO
 */

// Database configuration
$host = 'localhost'; // Change this to your MySQL host
$dbname = 'your_database_name'; // Change this to your database name
$username = 'your_username'; // Change this to your MySQL username
$password = 'your_password'; // Change this to your MySQL password
$charset = 'utf8mb4';

// Data Source Name (DSN)
$dsn = "mysql:host=$host;dbname=$dbname;charset=$charset";

// Options for PDO
$options = [
    PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
    PDO::ATTR_EMULATE_PREPARES   => false,
];

try {
    // Create a new PDO instance
    $pdo = new PDO($dsn, $username, $password, $options);
    echo "Successfully connected to the database!";
    
    // Example query to test the connection
    $stmt = $pdo->query("SELECT VERSION()");
    $version = $stmt->fetch();
    echo "\\nMySQL Version: " . $version['VERSION()'];
    
} catch (PDOException $e) {
    // Handle connection errors
    echo "Connection failed: " . $e->getMessage();
}

// Close the connection
$pdo = null;
?>