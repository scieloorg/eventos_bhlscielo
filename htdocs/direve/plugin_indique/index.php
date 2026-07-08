<?php
$popup = ($_REQUEST['popup'] != '' ? $_REQUEST['popup'] : "true");
?>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>P&aacute;gina de Teste</title>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
<script language="JavaScript" type="text/JavaScript">
<!--
function MM_openBrWindow(theURL,winName,features) { //v2.0
  window.open(theURL,winName,features);
  }
  //-->
  </script>
  </head>

  <body <?if ($popup != "false") {?> onload="MM_openBrWindow('<?=$lang?>/insert_events.php','Dir_Ev','width=460,height=280')" <? } ?>>
  
  <?php
	  if ($popup == "false") {
  ?>
  		<input type="Button" onclick="MM_openBrWindow('new_insert.php','Dir_Ev','width=420,height=300')" value="Indique seu evento">
  <?php
  	}	
  ?>
  </body>
  </html>
