<?php
/**
 * Form Processing Script
 * Handles form submission with validation and sanitization
 */

// Generate a random filename for this script
$random_filename = 'form_handler_' . time() . '_' . rand(1000, 9999) . '.php';

// Process form data if form was submitted
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Define allowed fields
    $allowed_fields = ['name', 'email', 'message', 'subject'];
    
    // Initialize result array
    $result = [
        'success' => true,
        'errors' => [],
        'data' => []
    ];
    
    // Process each allowed field
    foreach ($allowed_fields as $field) {
        if (isset($_POST[$field])) {
            $value = trim($_POST[$field]);
            
            // Validate and sanitize based on field type
            switch ($field) {
                case 'name':
                    if (empty($value)) {
                        $result['errors'][] = 'Name is required';
                    } else {
                        $result['data'][$field] = htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
                    }
                    break;
                    
                case 'email':
                    if (empty($value)) {
                        $result['errors'][] = 'Email is required';
                    } elseif (!filter_var($value, FILTER_VALIDATE_EMAIL)) {
                        $result['errors'][] = 'Invalid email format';
                    } else {
                        $result['data'][$field] = htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
                    }
                    break;
                    
                case 'subject':
                    if (!empty($value)) {
                        $result['data'][$field] = htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
                    }
                    break;
                    
                case 'message':
                    if (empty($value)) {
                        $result['errors'][] = 'Message is required';
                    } else {
                        $result['data'][$field] = htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
                    }
                    break;
            }
        }
    }
    
    // Check if there are any errors
    if (empty($result['errors'])) {
        // In a real application, you might save to database or send email here
        // For this example, we'll just save to a file
        
        $log_data = [
            'timestamp' => date('Y-m-d H:i:s'),
            'ip' => $_SERVER['REMOTE_ADDR'],
            'data' => $result['data']
        ];
        
        // Save form data to a log file
        $log_file = 'form_submissions.json';
        $existing_data = [];
        
        if (file_exists($log_file)) {
            $existing_data = json_decode(file_get_contents($log_file), true) ?: [];
        }
        
        $existing_data[] = $log_data;
        file_put_contents($log_file, json_encode($existing_data, JSON_PRETTY_PRINT));
        
        // Success response
        $result['message'] = 'Form submitted successfully!';
    } else {
        $result['success'] = false;
    }
    
    // Return JSON response
    header('Content-Type: application/json');
    echo json_encode($result);
    exit;
}

// If not POST request, show the form
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Form Handler</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 600px; margin: 50px auto; padding: 20px; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; }
        input, textarea { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; }
        textarea { height: 100px; }
        button { background-color: #4CAF50; color: white; padding: 10px 15px; border: none; border-radius: 4px; cursor: pointer; }
        button:hover { background-color: #45a049; }
        .error { color: red; margin-top: 5px; }
        .success { color: green; margin-top: 10px; }
    </style>
</head>
<body>
    <h1>Contact Form</h1>
    
    <?php if (isset($result) && !$result['success']): ?>
        <div class="error">
            <ul>
                <?php foreach ($result['errors'] as $error): ?>
                    <li><?php echo htmlspecialchars($error); ?></li>
                <?php endforeach; ?>
            </ul>
        </div>
    <?php endif; ?>
    
    <?php if (isset($result) && $result['success'] && isset($result['message'])): ?>
        <div class="success"><?php echo htmlspecialchars($result['message']); ?></div>
    <?php endif; ?>
    
    <form id="contactForm" method="POST">
        <div class="form-group">
            <label for="name">Name *</label>
            <input type="text" id="name" name="name" required>
        </div>
        
        <div class="form-group">
            <label for="email">Email *</label>
            <input type="email" id="email" name="email" required>
        </div>
        
        <div class="form-group">
            <label for="subject">Subject</label>
            <input type="text" id="subject" name="subject">
        </div>
        
        <div class="form-group">
            <label for="message">Message *</label>
            <textarea id="message" name="message" required></textarea>
        </div>
        
        <button type="submit">Submit</button>
    </form>
    
    <script>
        document.getElementById('contactForm').addEventListener('submit', function(e) {
            e.preventDefault();
            
            const formData = new FormData(this);
            const xhr = new XMLHttpRequest();
            
            xhr.open('POST', window.location.href, true);
            xhr.setRequestHeader('X-Requested-With', 'XMLHttpRequest');
            
            xhr.onreadystatechange = function() {
                if (xhr.readyState === 4) {
                    if (xhr.status === 200) {
                        const response = JSON.parse(xhr.responseText);
                        
                        if (response.success) {
                            document.body.innerHTML = '<div class="success">' + response.message + '</div>';
                        } else {
                            let errorHtml = '<div class="error"><ul>';
                            response.errors.forEach(function(error) {
                                errorHtml += '<li>' + error + '</li>';
                            });
                            errorHtml += '</ul></div>';
                            
                            document.body.innerHTML = errorHtml + document.body.innerHTML;
                        }
                    } else {
                        alert('An error occurred while processing your request.');
                    }
                }
            };
            
            xhr.send(formData);
        });
    </script>
</body>
</html>