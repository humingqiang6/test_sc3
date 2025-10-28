<?php
// Form processing script
// Random filename: form_handler_2ty20gmtfl.php

// Set the content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Define the file to save form data
$data_file = 'form_data.txt';

// Function to sanitize input data
function sanitize_input($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Check if form is submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Process form data
    $name = $email = $message = "";
    $name_err = $email_err = $message_err = "";

    // Validate and sanitize name
    if (empty($_POST["name"])) {
        $name_err = "Name is required";
    } else {
        $name = sanitize_input($_POST["name"]);
        if (!preg_match("/^[a-zA-Z-' ]*$/", $name)) {
            $name_err = "Only letters and white space allowed";
        }
    }

    // Validate and sanitize email
    if (empty($_POST["email"])) {
        $email_err = "Email is required";
    } else {
        $email = sanitize_input($_POST["email"]);
        if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $email_err = "Invalid email format";
        }
    }

    // Validate and sanitize message
    if (empty($_POST["message"])) {
        $message_err = "Message is required";
    } else {
        $message = sanitize_input($_POST["message"]);
    }

    // If no errors, save data to file
    if (empty($name_err) && empty($email_err) && empty($message_err)) {
        $form_data = array(
            'name' => $name,
            'email' => $email,
            'message' => $message,
            'timestamp' => date('Y-m-d H:i:s')
        );
        
        // Convert data to string format
        $data_string = "Name: " . $form_data['name'] . 
                      "\nEmail: " . $form_data['email'] . 
                      "\nMessage: " . $form_data['message'] . 
                      "\nTimestamp: " . $form_data['timestamp'] . 
                      "\n------------------------\n";
        
        // Save to file
        if (file_put_contents($data_file, $data_string, FILE_APPEND | LOCK_EX)) {
            $success_message = "Form submitted successfully!";
        } else {
            $error_message = "Error saving form data.";
        }
    }
}

// Display the form
function displayForm() {
    global $name, $email, $message, $name_err, $email_err, $message_err, $success_message, $error_message;
    ?>
    <!DOCTYPE html>
    <html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Form Handler</title>
        <style>
            body {
                font-family: Arial, sans-serif;
                max-width: 600px;
                margin: 50px auto;
                padding: 20px;
            }
            .form-group {
                margin-bottom: 15px;
            }
            label {
                display: block;
                margin-bottom: 5px;
                font-weight: bold;
            }
            input[type="text"], input[type="email"], textarea {
                width: 100%;
                padding: 8px;
                border: 1px solid #ccc;
                border-radius: 4px;
                box-sizing: border-box;
            }
            textarea {
                height: 100px;
            }
            .error {
                color: red;
                font-size: 0.9em;
            }
            .success {
                color: green;
                font-size: 1em;
                margin-bottom: 15px;
            }
            .submit-btn {
                background-color: #4CAF50;
                color: white;
                padding: 10px 20px;
                border: none;
                border-radius: 4px;
                cursor: pointer;
            }
            .submit-btn:hover {
                background-color: #45a049;
            }
        </style>
    </head>
    <body>
        <h2>Contact Form</h2>
        
        <?php if (isset($success_message)): ?>
            <div class="success"><?php echo $success_message; ?></div>
        <?php endif; ?>
        
        <?php if (isset($error_message)): ?>
            <div class="error"><?php echo $error_message; ?></div>
        <?php endif; ?>
        
        <form method="post" action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]); ?>">
            <div class="form-group">
                <label for="name">Name:</label>
                <input type="text" id="name" name="name" value="<?php echo isset($name) ? $name : ''; ?>">
                <span class="error"><?php echo isset($name_err) ? $name_err : ''; ?></span>
            </div>
            
            <div class="form-group">
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" value="<?php echo isset($email) ? $email : ''; ?>">
                <span class="error"><?php echo isset($email_err) ? $email_err : ''; ?></span>
            </div>
            
            <div class="form-group">
                <label for="message">Message:</label>
                <textarea id="message" name="message"><?php echo isset($message) ? $message : ''; ?></textarea>
                <span class="error"><?php echo isset($message_err) ? $message_err : ''; ?></span>
            </div>
            
            <button type="submit" class="submit-btn">Submit</button>
        </form>
        
        <p><small>Form data is saved to: <?php echo $GLOBALS['data_file']; ?></small></p>
    </body>
    </html>
    <?php
}

// Show the form if not submitted or if there are errors
if ($_SERVER["REQUEST_METHOD"] != "POST" || (!empty($name_err) || !empty($email_err) || !empty($message_err))) {
    displayForm();
}
?>