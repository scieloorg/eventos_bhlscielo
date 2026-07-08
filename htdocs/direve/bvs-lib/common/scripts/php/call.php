<?php

include("wxis.php");

$task = $_REQUEST["task"] ?? "";

if ( $task == " list " )
{
	print(wxis_list($_REQUEST["wxis_parameters"]));
}

if ( $task == " search " )
{
	print(wxis_search($_REQUEST["wxis_parameters"]));
}

if ( $task == " index " )
{
	print(wxis_index($_REQUEST["wxis_parameters"]));
}

if ( $task == " edit " )
{
	print(wxis_edit($_REQUEST["wxis_parameters"]));
}

if ( $task == " write " )
{
	print(wxis_write($_REQUEST["wxis_parameters"],$_REQUEST["wxis_write_content"]));
}

if ( $task == " delete " )
{
	print(wxis_delete($_REQUEST["wxis_parameters"]));
}

if ( $task == " control " )
{
	print(wxis_control($_REQUEST["wxis_parameters"]));
}

?>
