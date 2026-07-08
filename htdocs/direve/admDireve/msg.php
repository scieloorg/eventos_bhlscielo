<?php
//echo("usuario invalido");
?>
<html>
	<head>
		<title>
		<? echo $_GET["title"]; ?>
		</title>
	<script languaje:"JavaScript">
	function close_up(){
	//self.close();
	history.go(-1);
	}
	</script>
	<link rel="stylesheet" href="/direve/admDireve/css/diradm.css" type="text/css"/>	
	</head>
	<body>
	<table align="center">
		<tr align="center">
			<td>
			<h1><? echo $_GET["title"]; ?></h1>
			</td>
		</tr>
		<tr align="center"">
			<td>
				<br/>
				<h3><b><? echo $_GET["msg"];?></b></h3>
			</td>
		</tr>
	</table>
	<center><input type="Button" name="Go" value="<? echo $_GET["buttonBack"]; ?>" onClick="javascript:close_up();"></center>
	</body>
</html>
