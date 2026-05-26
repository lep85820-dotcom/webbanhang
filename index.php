<?php
session_start();

$url = $_GET['url'] ?? '';
$url = rtrim($url, '/');
$url = filter_var($url, FILTER_SANITIZE_URL);
$url = explode('/', $url);

$controllerName = isset($url[0]) && $url[0] != '' ? ucfirst($url[0]) . 'Controller' : 'ProductController';
$action = $url[1] ?? 'list';
$id = $url[2] ?? null;

require_once 'app/config/database.php';
require_once 'app/controllers/' . $controllerName . '.php';

$controller = new $controllerName();
if (method_exists($controller, $action)) {
    if ($id) {
        $controller->$action($id);
    } else {
        $controller->$action();
    }
} else {
    die('Action not found: ' . $action);
}
?>
