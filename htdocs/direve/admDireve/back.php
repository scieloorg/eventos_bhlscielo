<?php

	include ('diradm.inc');

	if ($mfn) {
		$file = $record_unlock_script.$mfn;

	 	$fp = fopen($file, "r");
        	$r = fread($fp, 99999);
	        fclose($fp);
	}
//echo $home_back;
header ("Location: $home_back");

?>
