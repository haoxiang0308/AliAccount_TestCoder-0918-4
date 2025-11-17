<?php
// PHP script to handle form processing
// This script demonstrates handling form data with validation and sanitization

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Check if the request method is POST
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Initialize an array to store form data
    $formData = [];
    $errors = [];

    // Process each form field with validation and sanitization
    if (isset($_POST['name'])) {
        $name = trim($_POST['name']);
        if (empty($name)) {
            $errors[] = "Name is required.";
        } elseif (strlen($name) < 2) {
            $errors[] = "Name must be at least 2 characters long.";
        } else {
            $formData['name'] = htmlspecialchars($name, ENT_QUOTES, 'UTF-8');
        }
    }

    if (isset($_POST['email'])) {
        $email = trim($_POST['email']);
        if (empty($email)) {
            $errors[] = "Email is required.";
        } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $errors[] = "Email format is invalid.";
        } else {
            $formData['email'] = htmlspecialchars($email, ENT_QUOTES, 'UTF-8');
        }
    }

    if (isset($_POST['message'])) {
        $message = trim($_POST['message']);
        if (empty($message)) {
            $errors[] = "Message is required.";
        } elseif (strlen($message) > 1000) {
            $errors[] = "Message is too long (max 1000 characters).";
        } else {
            $formData['message'] = htmlspecialchars($message, ENT_QUOTES, 'UTF-8');
        }
    }

    // If no errors, process the data (save to file, database, etc.)
    if (empty($errors)) {
        // Example: Save to a text file
        $logEntry = date('Y-m-d H:i:s') . " - Name: " . $formData['name'] . 
                   ", Email: " . $formData['email'] . 
                   ", Message: " . $formData['message'] . "\n";
        
        // Append to a log file
        file_put_contents('/workspace/form_submissions.txt', $logEntry, FILE_APPEND | LOCK_EX);
        
        // Success response
        echo "<!DOCTYPE html>
        <html lang='en'>
        <head>
            <meta charset='UTF-8'>
            <meta name='viewport' content='width=device-width, initial-scale=1.0'>
            <title>Form Submission Result</title>
            <style>
                body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
                .container { max-width: 600px; margin: 0 auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
                .success { color: #2ecc71; }
                .error { color: #e74c3c; }
                .back-link { margin-top: 20px; }
                .back-link a { color: #3498db; text-decoration: none; }
                .back-link a:hover { text-decoration: underline; }
            </style>
        </head>
        <body>
            <div class='container'>
                <h2 class='success'>Form Submitted Successfully!</h2>
                <p>Your information has been processed:</p>
                <ul>
                    <li><strong>Name:</strong> " . $formData['name'] . "</li>
                    <li><strong>Email:</strong> " . $formData['email'] . "</li>
                    <li><strong>Message:</strong> " . $formData['message'] . "</li>
                </ul>
                <div class='back-link'>
                    <a href='javascript:history.back()'>&larr; Back to Form</a>
                </div>
            </div>
        </body>
        </html>";
    } else {
        // Display errors
        echo "<!DOCTYPE html>
        <html lang='en'>
        <head>
            <meta charset='UTF-8'>
            <meta name='viewport' content='width=device-width, initial-scale=1.0'>
            <title>Form Submission Result</title>
            <style>
                body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
                .container { max-width: 600px; margin: 0 auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
                .error { color: #e74c3c; }
                .back-link { margin-top: 20px; }
                .back-link a { color: #3498db; text-decoration: none; }
                .back-link a:hover { text-decoration: underline; }
            </style>
        </head>
        <body>
            <div class='container'>
                <h2 class='error'>There were errors with your submission:</h2>
                <ul>";
        foreach ($errors as $error) {
            echo "<li>" . htmlspecialchars($error, ENT_QUOTES, 'UTF-8') . "</li>";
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
    // If not a POST request, display the form
    echo "<!DOCTYPE html>
    <html lang='en'>
    <head>
        <meta charset='UTF-8'>
        <meta name='viewport' content='width=device-width, initial-scale=1.0'>
        <title>Contact Form</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
            .container { max-width: 600px; margin: 0 auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
            .form-group { margin-bottom: 20px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input[type='text'], input[type='email'], textarea { width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px; box-sizing: border-box; }
            textarea { height: 120px; resize: vertical; }
            button { background-color: #3498db; color: white; padding: 12px 20px; border: none; border-radius: 4px; cursor: pointer; font-size: 16px; }
            button:hover { background-color: #2980b9; }
        </style>
    </head>
    <body>
        <div class='container'>
            <h2>Contact Form</h2>
            <form method='POST' action=''>
                <div class='form-group'>
                    <label for='name'>Name *</label>
                    <input type='text' id='name' name='name' required>
                </div>
                <div class='form-group'>
                    <label for='email'>Email *</label>
                    <input type='email' id='email' name='email' required>
                </div>
                <div class='form-group'>
                    <label for='message'>Message *</label>
                    <textarea id='message' name='message' required></textarea>
                </div>
                <button type='submit'>Submit</button>
            </form>
        </div>
    </body>
    </html>";
}
?>