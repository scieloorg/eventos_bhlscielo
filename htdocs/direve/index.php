<?php

$dirName=dirname(__FILE__).'/';
require($dirName . "global.php");

$cgiList[] = "xml[]=http://" . $def["ENVIRONMENT"]["SERVERNAME"] . "/cgi-bin/wxis.exe/?IsisScript=direve/main.xis|lang=".$lang;
$cgiList[] = "xsl=xsl/direve-main.xsl";
$cgiList[] = "lang=" . $lang;
$cgiList[] = "xml[]=GET";

$cgiParams = join("&", $cgiList);

header ("Location: /direve/xmlListT.php?" . $cgiParams );


?>
