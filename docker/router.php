<?php

$appRoot = dirname(__DIR__);
$documentRoot = $appRoot . "/htdocs";
$requestUri = $_SERVER["REQUEST_URI"] ?? "/";
$path = parse_url($requestUri, PHP_URL_PATH) ?: "/";

sendSecurityHeaders();

if ($path === "/healthz") {
    sendHealthResponse($appRoot, false);
    return true;
}

if ($path === "/readyz") {
    sendHealthResponse($appRoot, true);
    return true;
}

if (strncmp($path, "/cgi-bin/wxis.exe", 17) === 0) {
    runWxis($appRoot, $path);
    return true;
}

$filePath = realpath($documentRoot . $path);
if ($filePath !== false && strncmp($filePath, realpath($documentRoot), strlen(realpath($documentRoot))) === 0 && is_file($filePath)) {
    if (pathinfo($filePath, PATHINFO_EXTENSION) !== "php") {
        serveStaticFile($filePath);
        return true;
    }

    return false;
}

return false;

function runWxis($appRoot, $path)
{
    $binary = $appRoot . "/cgi-bin/wxis.exe";
    $body = file_get_contents("php://input");
    $queryString = $_SERVER["QUERY_STRING"] ?? "";

    $env = array_merge($_ENV, array(
        "GATEWAY_INTERFACE" => "CGI/1.1",
        "REQUEST_METHOD" => $_SERVER["REQUEST_METHOD"] ?? "GET",
        "QUERY_STRING" => $queryString,
        "SCRIPT_NAME" => "/cgi-bin/wxis.exe",
        "SCRIPT_FILENAME" => $binary,
        "PATH_INFO" => substr($path, strlen("/cgi-bin/wxis.exe")) ?: "",
        "SERVER_NAME" => $_SERVER["SERVER_NAME"] ?? "localhost",
        "SERVER_PORT" => $_SERVER["SERVER_PORT"] ?? "80",
        "SERVER_PROTOCOL" => $_SERVER["SERVER_PROTOCOL"] ?? "HTTP/1.1",
        "CONTENT_TYPE" => $_SERVER["CONTENT_TYPE"] ?? "application/x-www-form-urlencoded",
        "CONTENT_LENGTH" => (string) strlen($body),
        "DOCUMENT_ROOT" => $appRoot . "/htdocs",
        "PATH_TRANSLATED" => $appRoot . "/htdocs/index.php",
        "REQUEST_URI" => $_SERVER["REQUEST_URI"] ?? "",
        "REDIRECT_STATUS" => "200",
    ));

    $descriptorSpec = array(
        0 => array("pipe", "r"),
        1 => array("pipe", "w"),
        2 => array("pipe", "w"),
    );

    $process = proc_open($binary, $descriptorSpec, $pipes, $appRoot . "/cgi-bin", $env);
    if (!is_resource($process)) {
        http_response_code(500);
        header("Content-Type: text/plain; charset=ISO-8859-1");
        echo "Unable to execute wxis.exe";
        return;
    }

    fwrite($pipes[0], $body);
    fclose($pipes[0]);
    $output = stream_get_contents($pipes[1]);
    fclose($pipes[1]);
    $error = stream_get_contents($pipes[2]);
    fclose($pipes[2]);
    $exitCode = proc_close($process);

    if ($exitCode !== 0) {
        http_response_code(500);
        header("Content-Type: text/plain; charset=ISO-8859-1");
        echo $error !== "" ? $error : "wxis.exe exited with status " . $exitCode;
        return;
    }

    header("Content-Type: text/xml; charset=ISO-8859-1");
    echo stripCgiHeaders($output);
}

function sendSecurityHeaders()
{
    if (headers_sent()) {
        return;
    }

    header("X-Frame-Options: DENY");
    header("X-Content-Type-Options: nosniff");
    header("Referrer-Policy: strict-origin-when-cross-origin");
    header("Permissions-Policy: camera=(), microphone=(), geolocation=(), payment=(), usb=()");
    header("Cross-Origin-Opener-Policy: same-origin");
    header("Cross-Origin-Embedder-Policy: require-corp");
    header("Cross-Origin-Resource-Policy: same-origin");
    header("Content-Security-Policy: default-src 'self'; script-src 'self' 'unsafe-inline'; style-src 'self' 'unsafe-inline'; img-src 'self' data:; object-src 'none'; base-uri 'self'; frame-ancestors 'none'; form-action 'self'");
    header("Cache-Control: no-store, no-cache, must-revalidate, max-age=0");
    header("Pragma: no-cache");
}

function serveStaticFile($filePath)
{
    $mimeTypes = array(
        "css" => "text/css",
        "gif" => "image/gif",
        "html" => "text/html",
        "htm" => "text/html",
        "ico" => "image/x-icon",
        "jpg" => "image/jpeg",
        "jpeg" => "image/jpeg",
        "js" => "application/javascript",
        "png" => "image/png",
        "txt" => "text/plain",
        "xml" => "application/xml",
    );

    $extension = strtolower(pathinfo($filePath, PATHINFO_EXTENSION));
    $contentType = $mimeTypes[$extension] ?? "application/octet-stream";
    if (strncmp($contentType, "text/", 5) === 0 || $contentType === "application/xml") {
        $contentType .= "; charset=ISO-8859-1";
    }

    header("Content-Type: " . $contentType);
    header("Content-Length: " . filesize($filePath));
    readfile($filePath);
}

function sendHealthResponse($appRoot, $includeReadinessChecks)
{
    $checks = array(
        "php" => PHP_VERSION_ID >= 80500,
        "document_root" => is_dir($appRoot . "/htdocs"),
    );

    if ($includeReadinessChecks) {
        $checks["wxis_executable"] = is_executable($appRoot . "/cgi-bin/wxis.exe");
        $checks["bases_readable"] = is_readable($appRoot . "/bases");
        $checks["direve_base_readable"] = is_readable($appRoot . "/bases/direve");
    }

    $healthy = !in_array(false, $checks, true);
    http_response_code($healthy ? 200 : 503);
    header("Content-Type: application/json; charset=UTF-8");

    echo json_encode(array(
        "status" => $healthy ? "ok" : "unhealthy",
        "service" => "eventos-bhlscielo-org",
        "checks" => $checks,
    ));
}

function stripCgiHeaders($output)
{
    $separator = strpos($output, "\r\n\r\n");
    if ($separator !== false) {
        return substr($output, $separator + 4);
    }

    $separator = strpos($output, "\n\n");
    if ($separator !== false && stripos(substr($output, 0, $separator), "Content-") !== false) {
        return substr($output, $separator + 2);
    }

    return $output;
}
?>
