<?php
// Set these variables in the server environment outside the web root.
define('DB_SERVER', getenv('DB_SERVER') ?: 'localhost');
define('DB_USERNAME', getenv('DB_USERNAME'));
define('DB_PASSWORD', getenv('DB_PASSWORD'));
define('DB_NAME', getenv('DB_NAME'));

if (!DB_USERNAME || DB_PASSWORD === false || !DB_NAME) {
    http_response_code(500);
    exit('Database configuration missing.');
}

mysqli_report(MYSQLI_REPORT_OFF);
$link = @mysqli_connect(DB_SERVER, DB_USERNAME, DB_PASSWORD, DB_NAME);
if (!$link) {
    http_response_code(500);
    exit('Database connection failed.');
}
