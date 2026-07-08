<?php
header('Content-type: text/xml');

ini_set("display_errors", false);
ini_set("display_startup_errors", false);
//ini_set('error_reporting', E_ALL);

include("docReader.class.php");
include("XSLTransformer.class.php");

if(isset($_REQUEST['lang'])) {
    if(preg_match("/^(pt|es|en)$/",$_REQUEST['lang'])) {
        $lang = $_REQUEST['lang'];
    }
}else {
    $lang = 'pt';
}


include("languages/language_$lang.php");

$parameters = array(
    "hostname" => $_SERVER['HTTP_HOST']	,
    "htdocs" => '/' . dirname($_SERVER['SCRIPT_FILENAME']),
    "lang" => $lang,
    "sitename" => htmlentities($RSS_LANG["title"]),
    "description" => htmlentities($RSS_LANG["description"]),
    "img_url" => "http://{$_SERVER['HTTP_HOST']}/direve/plugin_indique/$lang/suggest_event.gif",
    "img_title" => htmlentities($RSS_LANG["suggest_event"]),
    "img_link" => "http://{$_SERVER['HTTP_HOST']}/direve/plugin_indique/$lang/insert_events.php?lang=$lang"
);

$xml="http://{$_SERVER['HTTP_HOST']}/cgi-bin/wxis.exe/?IsisScript=direve/main.xis&lang=$lang";

$xsl="rss.xslt";

$transform = new XSLTransformer();
$transform->setParameters($parameters);

if($transform->setXsl($xsl)) {
    if($transform->setXml($xml)) {
        $transform->transform();
        if ($transform->getError() == 0) {
            echo $transform->getOutput();
        } else {
            echo "<p>Error transforming ",$xml,".</p>\n";
        }
    } else {
        echo "<p>",$xml,": ",$transform->getError(),"</p>\n";
    }

}

?>