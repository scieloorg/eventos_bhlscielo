function close_and_exit ( )
{
	parent.window.close();
	parent.opener.focus();
}

var wPreview = null;

function preview ( prevAction )
{
	wPreview = window.open( "", "preview", "top=0,left=0,height=530,width=785,menubar=no,location=no,resizable=yes,scrollbars=yes,status=yes" );
	setTimeout("document.formPreview.submit(); wPreview.focus();",200);
}

function attachW ( href )
{
	window.open( href, "attach", "top=20,left=20,height=540,width=785,menubar=no,location=no,resizable=yes,scrollbars=yes,status=yes" );
}
