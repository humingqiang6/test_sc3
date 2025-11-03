<?php
// PHP script to handle form processing
// This script processes form data and saves it to a file

// Process form data if form was submitted
if ($_POST) {
    // Collect form data
    $formData = [];
    foreach ($_POST as $key => $value) {
        if (is_array($value)) {
            $formData[$key] = implode(", ", $value);
        } else {
            $formData[$key] = htmlspecialchars($value, ENT_QUOTES, "UTF-8");
        }
    }

    // Generate a random filename for data storage
    $dataFilename = substr(str_shuffle("abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"), 0, 12) . ".txt";
    $filePath = __DIR__ . "/" . $dataFilename;

    // Prepare data to save
    $dataToSave = "Form Submission Data:
";
    $dataToSave .= date("Y-m-d H:i:s") . "
";
    $dataToSave .= str_repeat("-", 30) . "
";
    foreach ($formData as $key => $value) {
        $dataToSave .= "$key: $value
";
    }
    $dataToSave .= str_repeat("-", 30) . "

";

    // Save form data to file
    if (file_put_contents($filePath, $dataToSave)) {
        echo "<p>Form data saved to file: <strong>$dataFilename</strong></p>";
        echo "<p>File location: $filePath</p>";
        echo "<h3>Submitted Data:</h3><pre>" . print_r($formData, true) . "</pre>";
    } else {
        echo "<p>Error: Could not save form data to file.</p>";
    }
} else {
    // Display a sample form for testing
    echo "<h2>Sample Form for Testing</h2>";
    echo "<form method="post" action="">";
    echo "<p><label for="name">Name: </label><input type="text" name="name" id="name" required></p>";
    echo "<p><label for="email">Email: </label><input type="email" name="email" id="email" required></p>";
    echo "<p><label for="message">Message: </label><textarea name="message" id="message"></textarea></p>";
    echo "<p><input type="submit" value="Submit Form"></p>";
    echo "</form>";
}
?>
