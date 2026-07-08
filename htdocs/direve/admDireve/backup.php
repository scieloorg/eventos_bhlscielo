<?php

/*

backup.php
By Roberta M Takenaka
Last update: 28.05.2002
Description:
        1) Generate the backup of the edition and online databases according to the configuration set in diradm.inc.
        2) Return a xml file as output

Parameters that comes from diradm.inc
	$db_online	
	$db_online_bkp
	$db_edit
	$db_edit_bkp
*/


include ('functions.inc');
include ('diradm.inc');



echo '<?xml version="1.0" encoding="iso-8859-1" ?> ';
echo '<result function="backup" mode="data-process">';
$r = copy_ISIS_files ($db_online,$db_online_bkp);
if ($r) {
        $return = 'SUCCESS';
} else {
        $return = 'BACKUP_ERROR';
}

echo '<message>';
echo '<item type="message" class="info">';
echo 'backup: '.$db_online_bkp;
echo '</item>';
echo '<item type="return">';
echo $return;
echo '</item>';
echo '</message>';


$r = copy_ISIS_files ($db_edit,$db_edit_bkp);
if ($r) {
        $return = 'SUCCESS';
} else {
        $return = 'BACKUP_ERROR';
}

echo '<message>';
echo '<item type="message" class="info">';
echo 'backup: '.$db_edit_bkp;
echo '</item>';
echo '<item type="return">';
echo $return;
echo '</item>';
echo '</message>';

echo '</result>';

?>
