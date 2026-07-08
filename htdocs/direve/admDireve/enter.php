<?php

/**
 * TODO: Remover enter.xsl da aplicação.
 */

$user_type = "fatal_user";
if( isset($_POST["user"]) && isset($_POST["password"]) ){
    /**
     * TODO: implementar verificação de nome de usuário
     *       sugestão: preg_match('/^[a-zA-Z_-]{3,}$/', $_POST["password"]);
     */
    $username = $_POST["user"];
    
    $def = parse_ini_file('../direve.def');

    $xml = $def['PATH_DATABASE'] . 'admDireve/xml/users.xml';
    $xml = simplexml_load_file($xml);

    $user = $xml->xpath("//user[@name = '".$username."']");

    if (isset($user[0])){
        $user = $user[0];
        $pass = (String) $user['password'];

        if( $pass === $_POST["password"] ){
            $user_type = (String) $user['type'];
        }
    }
}

if ( $user_type == "fatal_user") {
	$href = "msg.php?msg=".$_POST["msg"]
            ."&buttonBack=".$_POST["buttonBack"]
            ."&title=".$_POST["title"];
	header("Location: " . $href);
} else {
	if ( !isset($_POST["lang"]) ) {
		$lang = "pt";
	}else{
		$lang = $_POST["lang"];
	}
	$cgiList = null;
	$cgiList[] = "lang=" . $lang;
	$cgiList[] = "login=" . $_POST["user"];
	$cgiList[] = "user_type=" . $user_type; // TODO: implementar sessão
	$cgiText = join("&",$cgiList);
	$href = "diradm.php?" . $cgiText;
	header("Location: ".$href);
}
?>
