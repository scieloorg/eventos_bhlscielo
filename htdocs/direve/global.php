<?php

$def = parse_ini_file(__DIR__ . "/direve.def", true);

$defaultLanguage = $def["SITE INFO"]["DEFAULT_LANGUAGE"] ?? "pt";
$requestedLanguage = $_REQUEST["lang"] ?? $defaultLanguage;
$lang = preg_match("/^(pt|es|en)$/", $requestedLanguage) ? $requestedLanguage : $defaultLanguage;
?>
