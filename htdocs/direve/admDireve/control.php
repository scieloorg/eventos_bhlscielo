<?php

/*
control.php
By Roberta M Takenaka
Last update: 28.05.2002
Description: 
	1) Update the system.xml file that contains the system status according to the Activate/Deactivate functions.
	2) Return a xml file as output

Parameters:
	$op - on or off
	$function - activate or deactivate
*/


function write ($file, $op) {
	
	$xml='<?xml version="1.0" encoding="iso-8859-1"?>
	<system>
        	<status>'.$op.'</status>
	</system>
	';

	$fp = fopen($file, "w");
	fwrite($fp, $xml);			
	fclose($fp);
}

function read ($file, $op) {
	
        $fp = fopen($file, "r");
        $xml = fread($fp, 99999);
        fclose($fp);
	$op= substr($xml,0,strpos($xml,'</status>'));
	$op = substr($op,strpos($xml,'<status>')+strlen('<status>'));
	
}


include ("diradm.inc");
$file = $system_xml;
echo $_REQUEST;
write($file,$op);
read($file,$op);


echo '<?xml version="1.0" encoding="iso-8859-1" ?>
<result function="'.$_GET["function"].'">
        <message>
                <item type="return">'.$op.'</item>
        </message>
</result>';

?>
