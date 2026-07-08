<?
ini_set('display_errors', false);
// TODO: Remover old2new.php
require("../old2new.php");
$def = parse_ini_file("../direve.def");

/*
function readConfiguration(&$MY_CONFIGURATION) {
	$filename = "diradm.cfg";
	$fd = fopen ($filename, "r");
	$contents = fread ($fd, filesize ($filename));
	fclose ($fd);
	$MY_CONFIGURATION_ITEM = explode ("\n", $contents);
	foreach ($MY_CONFIGURATION_ITEM as $item){
		$id = substr($item,0,strpos($item,'='));
		$MY_CONFIGURATION[$id]= trim(substr($item,strpos($item,'=')+1));
	}
} 

readConfiguration($MY_CONFIGURATION);
*/

if (!$lang) $lang = 'pt';

$date = date("YmdHi");
$backupDir = $def["PATH_DATABASE"] . 'admDireve/backup/' . substr($date,0,7) . '/';
$db_edit = $def["PATH_DATABASE"] . 'admDireve/direve' ;
$db_edit_bkp = $backupDir.basename($db_edit).'_'.$date;
$db_online_tmp = $def["PATH_DATABASE"] . 'admDireve/online_tmp';
$db_online = $def["PATH_DATABASE"] . 'online';
$db_online_bkp = $backupDir.basename($db_online).'_'.$date;

/*
echo $db_edit.'<br>';
echo $db_edit_bkp.'<br>';
echo $db_online_tmp.'<br>' ;
echo $db_online_bkp.'<br>';
echo $db_online .'<br>';
*/
$system_xml   = $def["DOCUMENT_ROOT"] . $def["PATH_DATA"] . 'admDireve/xml/system.xml';
$db_status_xml= $def["DOCUMENT_ROOT"] . $def["PATH_DATA"] . 'admDireve/xml/status-db.xml';
$xsl_home = 'admDireve/xsl/home.xsl';

$defaultVars = '&lang='.$lang.'&user_type='.$user_type.'&login='.$login;

$db_status_script = 'http://' . $def["SERVERNAME"] . '/cgi-bin/wxis.exe/?IsisScript=direve/admDireve/unlock.xis&db='.$db_edit.'&op=STATUS'.'&statusXML='.$db_status_xml;
$record_unlock_script= 'http://' . $def["SERVERNAME"] . '/cgi-bin/wxis.exe/?IsisScript=direve/admDireve/unlock.xis&db='.$db_edit.'&statusXML='.$db_status_xml.'&mnf=';

$db_status_script = str_replace (' ','+',$db_status_script);
$record_unlock_script = str_replace (' ','+',$record_unlock_script);

$home = 'http://' . $def["SERVERNAME"] . '/direve/xmlRoot.php?xml=http://' . $def["SERVERNAME"] . '/cgi-bin/wxis.exe/?IsisScript=direve/admDireve/iyp/iyp.xis|iyp_def=direve/admDireve/diradm.def|page=1|expr=$&xsl='.$xsl_home.$defaultVars;
$home_back = 'http://' . $def["SERVERNAME"] . '/direve/xmlRoot.php?xml='.$xml_back.'&xsl='.$xsl_home.$defaultVars;

?>
