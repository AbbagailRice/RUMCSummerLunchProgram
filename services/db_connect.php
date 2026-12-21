<?php
//grab the credentials from render
$host = getenv('DB_HOST');
$port = getenv('DB_PORT');
$dbname = getenv('DB_NAME');
$username = getenv('DB_USER');
$password = getenv('DB_PASS');

//SSL certificate path
$caPath= __DIR__ . '/../isrgrootx1.pem';

//check SSL certificate
error_log("PHP version: " . PHP_VERSION);
error_log("OpenSSL loaded: " . (extension_loaded('openssl') ? 'YES' : 'NO'));
error_log("Certificate exists: " . (file_exists($caPath) ? 'YES' : 'NO'));
error_log("Certificate readable: " . (is_readable($caPath) ? 'YES' : 'NO'));

if (!is_readable($caPath)) {
    http_response_code(503);
    die("Database SSL configuration error.");
}

//try to connect normally (if DB isalready on)
try{
    //dns string for the connection
    $dsn = "mysql:host=$host;port=$port;dbname=$dbname;charset=utf8mb4";

    //PDO security options
    $options = [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION, //throw exceptions on errors
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC, //fetch associative arrays 
        PDO::ATTR_EMULATE_PREPARES => false, //use real prepared statements this is for the sql injecttion security
        PDO::MYSQL_ATTR_SSL_CA => $caPath,
        PDO::MYSQL_ATTR_SSL_VERIFY_SERVER_CERT => true,
    ];

    //create a new PDO instance
    $pdo = new PDO($dsn, $username, $password, $options);

    //put us in the right time zone because apperently we are in utc and not est
    $pdo->exec("SET time_zone = '-04:00';");

}
catch (PDOException $e) {
    //record the error in render logs
    error_log("Database connection failed: " . $e->getMessage());

    //let the user know the database is unavailable
    http_response_code(503);
    die("The database is temporarily unavailable. Please try again later.");
}

?>