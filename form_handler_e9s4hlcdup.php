<?php
// Form processing script
// This script handles form data and saves it to a file or database

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Check if form was submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Process form data
    $name = isset($_POST['name']) ? sanitizeInput($_POST['name']) : '';
    $email = isset($_POST['email']) ? sanitizeInput($_POST['email']) : '';
    $message = isset($_POST['message']) ? sanitizeInput($_POST['message']) : '';
    
    // Validation
    $errors = array();
    
    if (empty($name)) {
        $errors[] = "Name is required";
    }
    
    if (empty($email)) {
        $errors[] = "Email is required";
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = "Invalid email format";
    }
    
    if (empty($message)) {
        $errors[] = "Message is required";
    }
    
    if (empty($errors)) {
        // Save form data to a file (in a real application, you might use a database)
        $data = array(
            'name' => $name,
            'email' => $email,
            'message' => $message,
            'timestamp' => date('Y-m-d H:i:s')
        );
        
        $json_data = json_encode($data, JSON_PRETTY_PRINT);
        file_put_contents('form_submissions.json', $json_data . ",\n", FILE_APPEND | LOCK_EX);
        
        // Success response
        echo "<!DOCTYPE html>
        <html>
        <head>
            <title>Form Submitted</title>
            <style>
                body { font-family: Arial, sans-serif; margin: 50px; }
                .success { color: green; }
            </style>
        </head>
        <body>
            <div class='success'>
                <h2>Form Submitted Successfully!</h2>
                <p>Thank you, <strong>" . $name . "</strong>, for your message.</p>
                <p>We'll contact you at <strong>" . $email . "</strong> soon.</p>
                <p><a href='".$_SERVER['PHP_SELF']."'>Submit another form</a></p>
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
                body { font-family: Arial, sans-serif; margin: 50px; }
                .error { color: red; }
            </style>
        </head>
        <body>
            <div class='error'>
                <h2>Please fix the following errors:</h2>
                <ul>";
        foreach ($errors as $error) {
            echo "<li>" . $error . "</li>";
        }
        echo "      </ul>
                <p><a href='".$_SERVER['PHP_SELF']."'>Go back to form</a></p>
            </div>
        </body>
        </html>";
    }
} else {
    // Display the form
    echo "<!DOCTYPE html>
    <html>
    <head>
        <title>Contact Form</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 50px; }
            form { max-width: 500px; }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input, textarea { width: 100%; padding: 8px; box-sizing: border-box; }
            input[type='submit'] { background: #007cba; color: white; border: none; padding: 10px 20px; cursor: pointer; }
            input[type='submit']:hover { background: #005a87; }
        </style>
    </head>
    <body>
        <h1>Contact Form</h1>
        <form method='post' action='" . $_SERVER['PHP_SELF'] . "'>
            <div class='form-group'>
                <label for='name'>Name:</label>
                <input type='text' id='name' name='name' required>
            </div>
            
            <div class='form-group'>
                <label for='email'>Email:</label>
                <input type='email' id='email' name='email' required>
            </div>
            
            <div class='form-group'>
                <label for='message'>Message:</label>
                <textarea id='message' name='message' rows='5' required></textarea>
            </div>
            
            <input type='submit' value='Submit'>
        </form>
    </body>
    </html>";
}
?>