<?php
/**
 * PHP Script for Processing Form Data
 * This script handles form submissions, validates input, and saves data
 */

// Set content type
header('Content-Type: text/html; charset=utf-8');

// Define allowed form fields
$allowed_fields = ['name', 'email', 'message', 'subject'];

// Function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Function to validate email
function validateEmail($email) {
    return filter_var($email, FILTER_VALIDATE_EMAIL);
}

// Check if form was submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    
    // Initialize an array to store form data
    $formData = array();
    $errors = array();
    
    // Process each allowed field
    foreach ($allowed_fields as $field) {
        if (isset($_POST[$field])) {
            $value = sanitizeInput($_POST[$field]);
            
            // Special validation for email field
            if ($field === 'email' && !empty($value) && !validateEmail($value)) {
                $errors[] = "Invalid email format";
            }
            
            $formData[$field] = $value;
        }
    }
    
    // Check for required fields (adjust as needed)
    if (empty($formData['name'])) {
        $errors[] = "Name is required";
    }
    
    if (empty($formData['email'])) {
        $errors[] = "Email is required";
    }
    
    // If no errors, process the form
    if (empty($errors)) {
        
        // Save form data to a file (you could also save to database)
        $logData = date('Y-m-d H:i:s') . " - " . 
                  "Name: " . $formData['name'] . ", " .
                  "Email: " . $formData['email'] . ", " .
                  "Subject: " . (isset($formData['subject']) ? $formData['subject'] : 'N/A') . ", " .
                  "Message: " . (isset($formData['message']) ? substr($formData['message'], 0, 100) . "..." : 'N/A') . "\n";
        
        // Write to log file
        file_put_contents('form_submissions.log', $logData, FILE_APPEND | LOCK_EX);
        
        // Success response
        echo "<!DOCTYPE html>
        <html>
        <head>
            <title>Form Submission Result</title>
            <style>
                body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
                .container { max-width: 600px; margin: 0 auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
                .success { color: green; }
                .error { color: red; }
                .back-link { margin-top: 20px; }
                a { color: #007cba; text-decoration: none; }
                a:hover { text-decoration: underline; }
            </style>
        </head>
        <body>
            <div class='container'>
                <h2 class='success'>Form Submitted Successfully!</h2>
                <p>Thank you, <strong>" . $formData['name'] . "</strong>, for your submission.</p>
                <p>We have received your message and will contact you at <strong>" . $formData['email'] . "</strong> shortly.</p>
                
                <div class='back-link'>
                    <a href='javascript:history.back()'>&larr; Back to Form</a>
                </div>
            </div>
        </body>
        </html>";
    } else {
        // Display errors
        echo "<!DOCTYPE html>
        <html>
        <head>
            <title>Form Errors</title>
            <style>
                body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
                .container { max-width: 600px; margin: 0 auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
                .error { color: red; margin-bottom: 15px; }
                ul { margin: 10px 0; padding-left: 20px; }
                .back-link { margin-top: 20px; }
                a { color: #007cba; text-decoration: none; }
                a:hover { text-decoration: underline; }
            </style>
        </head>
        <body>
            <div class='container'>
                <h2 class='error'>Please fix the following errors:</h2>
                <ul>";
        foreach ($errors as $error) {
            echo "<li>" . $error . "</li>";
        }
        echo "      </ul>
                <div class='back-link'>
                    <a href='javascript:history.back()'>&larr; Back to Form</a>
                </div>
            </div>
        </body>
        </html>";
    }
} else {
    // Display the form if accessed directly
    echo "<!DOCTYPE html>
    <html>
    <head>
        <title>Contact Form</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
            .container { max-width: 600px; margin: 0 auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input, textarea { width: 100%; padding: 8px; border: 1px solid #ddd; border-radius: 4px; box-sizing: border-box; }
            textarea { height: 120px; }
            input[type='submit'] { background-color: #007cba; color: white; border: none; padding: 12px 20px; cursor: pointer; font-size: 16px; }
            input[type='submit']:hover { background-color: #005a87; }
        </style>
    </head>
    <body>
        <div class='container'>
            <h2>Contact Form</h2>
            <form method='post' action='" . htmlspecialchars($_SERVER["PHP_SELF"]) . "'>
                <div class='form-group'>
                    <label for='name'>Name *</label>
                    <input type='text' id='name' name='name' required>
                </div>
                
                <div class='form-group'>
                    <label for='email'>Email *</label>
                    <input type='email' id='email' name='email' required>
                </div>
                
                <div class='form-group'>
                    <label for='subject'>Subject</label>
                    <input type='text' id='subject' name='subject'>
                </div>
                
                <div class='form-group'>
                    <label for='message'>Message</label>
                    <textarea id='message' name='message' placeholder='Enter your message here...'></textarea>
                </div>
                
                <input type='submit' value='Submit'>
            </form>
        </div>
    </body>
    </html>";
}
?>