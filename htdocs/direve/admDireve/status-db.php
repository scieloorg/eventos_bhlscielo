<?php


if ($user_type == 'adm') {
        $fp = fopen($db_status_script,'r');
        if ($fp) {
                $xml = fread($fp, 99999);
        }
        fclose ($fp);
/*
        $fp = fopen($db_status_xml, "w");
        fwrite($fp, $xml);
        fclose($fp);
*/
}

?>
