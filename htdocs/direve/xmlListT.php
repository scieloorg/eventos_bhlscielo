<?php

// TODO: Descomentar em ambiente de produção
// error_reporting( 0 );
// ini_set('display_errors', false);

// TODO: Remover old2new.php
require("old2new.php");

//TODO: Remover esta bilioteca
//require("../direve/bvs-lib/common/scripts/php/xslt.php");
global $debug;

$def = parse_ini_file("direve.def");

function docURL ( $docURL )
{
	global $def;

    
	if ( strncmp($docURL,"http://",7) != 0 && strncmp($docURL,"https://",8) != 0 )
	{
		if ( strcmp(substr($docURL,0,1),"/") != 0 )
		{
			if ( strcmp(substr($docURL,1,1),":") != 0 )
			{
				if ( strcmp($docURL,"GET") != 0 )
				{
					if ( strcmp($docURL,"POST") != 0 )
					{
						$docURL = $def["DOCUMENT_ROOT"] . $def["PATH_DATA"] . $docURL;
					}
				}
			}
		}
	}

	$docURL = str_replace("|","&",$docURL);
	$docURL = defReplace($docURL);

	return $docURL;
}

function defReplace($str){
	global $def;
	
	$find = array("(\[PATH_DATABASE\])", "(\[DOCUMENT_ROOT\])","(\[PATH_DATA\])","(\[PATH_CGI-BIN\])", "(\[SERVERNAME\])");
	$replace = array($def["PATH_DATABASE"] ?? "",  $def["DOCUMENT_ROOT"] ?? "", $def["PATH_DATA"] ?? "", $def["PATH_CGI-BIN"] ?? "", $def["SERVERNAME"] ?? "");

	$changedStr = preg_replace ($find, $replace, $str);
	
	return $changedStr;
}



function keyValue ( $mode, $key, $value )
{
	$value = str_replace("&","&amp;",stripslashes($value));
	return "   <" . $mode . "-" . $key . ">" . $value . "</" . $mode . "-" . $key . ">\n";
}

function xmlPOSTGET ( $httpVars, $mode )
{
	$returnXML = "<" . $mode . ">\n";
	foreach ($httpVars as $key => $value)
	{
		if ( gettype($value) == "array" )
		{
			foreach ($value as $item)
			{
			
				$returnXML .= keyValue($mode,$key,$item);
			}
		}
		else
		{
			$returnXML .= keyValue($mode,$key,$value);
		}
	}
	$returnXML .= "</" . $mode . ">\n";

	return $returnXML;
}

function encodeValues( $docURL )
{
	$splited1 = explode("?", $docURL, 2);
	if ( count($splited1) < 2 )
	{
		return $docURL;
	}
	$splited2 = explode("&", $splited1[1]);
	if ( count($splited2) < 2 )
	{
		return $docURL;
	}
	$docURL = $splited1[0] . "?";
	$first = true;
	foreach ($splited2 as $value)
	{
		if ( $first )
		{
			$first = false;
		}
		else
		{
			$docURL .= "&";
		}
		$splited3 = explode("=", $value, 2);
		$docURL .= $splited3[0];
		if ( count($splited3) > 1 )
		{
			$docURL .= "=" . urlencode($splited3[1]);
		}
	}
	die($docURL);
	return $docURL;
}


function PostIt($url) { 

	// Strip URL  
	$url_parts = parse_url($url);
	$host = $url_parts["host"] ?? "";
	$port = $url_parts["port"] ?? 80;
	$path = $url_parts["path"] ?? "/";
	$query = $url_parts["query"] ?? "";
	$timeout = 10;
	$contentLength = strlen($query);
	$result = "";

	
	// Generate the request header 
      $ReqHeader =  
      "POST $path HTTP/1.0\r\n". 
      "Host: $host\r\n". 
      "User-Agent: PostIt\r\n". 
      "Content-Type: application/x-www-form-urlencoded\r\n". 
      "Content-Length: $contentLength\r\n\r\n". 
      "$query"; 

	if ($host == "") {
		return "";
	}

	// Open the connection to the host 
	$fp = fsockopen($host, $port, $errno, $errstr, $timeout);
	if ($fp) {
		fputs( $fp, $ReqHeader ); 
		while (!feof($fp)){
			$result .= fgets($fp, 4096);
		}		
	}		
    
    return strstr($result,"<"); 
} 


function isLocalWxisURL($url)
{
	$url_parts = parse_url($url);
	$path = $url_parts["path"] ?? "";
	return $path == "/cgi-bin/wxis.exe" || strncmp($path, "/cgi-bin/wxis.exe/", 18) == 0;
}

function runLocalWxisURL($url)
{
	global $def;

	$url_parts = parse_url($url);
	$query = $url_parts["query"] ?? "";
	$path = $url_parts["path"] ?? "/cgi-bin/wxis.exe";
	$documentRoot = $def["DOCUMENT_ROOT"] ?? dirname(__DIR__);
	$appRoot = dirname(rtrim($documentRoot, "/"));
	$binary = $appRoot . "/cgi-bin/wxis.exe";

	if (!is_executable($binary)) {
		return "";
	}

	$env = array_merge($_ENV, array(
		"GATEWAY_INTERFACE" => "CGI/1.1",
		"REQUEST_METHOD" => "POST",
		"QUERY_STRING" => "",
		"SCRIPT_NAME" => "/cgi-bin/wxis.exe",
		"SCRIPT_FILENAME" => $binary,
		"PATH_INFO" => substr($path, strlen("/cgi-bin/wxis.exe")) ?: "",
		"SERVER_NAME" => $def["SERVERNAME"] ?? "localhost",
		"SERVER_PORT" => "80",
		"SERVER_PROTOCOL" => "HTTP/1.0",
		"CONTENT_TYPE" => "application/x-www-form-urlencoded",
		"CONTENT_LENGTH" => (string) strlen($query),
		"DOCUMENT_ROOT" => $documentRoot,
		"PATH_TRANSLATED" => rtrim($documentRoot, "/") . "/index.php",
		"REQUEST_URI" => $path . ($query != "" ? "?" . $query : ""),
		"REDIRECT_STATUS" => "200",
	));

	$descriptorSpec = array(
		0 => array("pipe", "r"),
		1 => array("pipe", "w"),
		2 => array("pipe", "w"),
	);

	$process = proc_open($binary, $descriptorSpec, $pipes, $appRoot . "/cgi-bin", $env);
	if (!is_resource($process)) {
		return "";
	}

	fwrite($pipes[0], $query);
	fclose($pipes[0]);
	$output = stream_get_contents($pipes[1]);
	fclose($pipes[1]);
	$error = stream_get_contents($pipes[2]);
	fclose($pipes[2]);
	$exitCode = proc_close($process);

	if ($exitCode !== 0) {
		return "";
	}

	return stripLocalCgiHeaders($output);
}

function stripLocalCgiHeaders($output)
{
	$separator = strpos($output, "\r\n\r\n");
	if ($separator !== false) {
		return substr($output, $separator + 4);
	}

	$separator = strpos($output, "\n\n");
	if ($separator !== false && stripos(substr($output, 0, $separator), "Content-") !== false) {
		return substr($output, $separator + 2);
	}

	return $output;
}

function getDoc ( $getDocURL, $keepXMLHeader )
{
	global $xmlBuffer;
	$freadMaxLength = 500000;
	$ret = "";

	if ( $getDocURL == "GET" )
	{
		return xmlPOSTGET($_GET,"get");
	}

	if ( $getDocURL == "POST" )
	{
		return xmlPOSTGET($_POST,"post");
	}

	/* utiliza metodo POST para chamadas a scripts com passagem de parametros
	   alteracao realizada para funcionamento correto do LIS em alguns ambientes NT e Win2000
	*/

	if ( strrpos($getDocURL,"?") )
	{
		if (isLocalWxisURL($getDocURL)) {
			$ret = runLocalWxisURL($getDocURL);
		} else {
			$ret = postIT($getDocURL);
		}
  	}else{
		$ret = "";
		$fp = fopen ($getDocURL, "r");
		if ($fp)
		{
			while (!feof ($fp)) {
			    $buffer= fgets($fp, 8096);
				$ret.= $buffer;
			}
			fclose ($fp);
		}	
	}
	if ( $keepXMLHeader )
	{
		return $ret;
	}

	/* tira  xml processing instruction do inicio do XML */
	if ( strncasecmp($ret, "<?xml", 5) == 0 )	/* 5 é o tamanho do "<?xml" */
	{
		$pos = strpos($ret, "?>");
		if ( $pos > 0 )
		{
			$ret = substr_replace($ret,"",0,$pos + 2);
		}
	}

	return $ret;
}

/**
 * Aplica XSL sobre um documento XML.
 *
 * @global Array $def configuração do sistema
 * @param String $xml_str conteúdo de um documento XML
 * @param String $xsl_path caminho para XSL
 * @param Array $params parâmetros para XSL
 * @return String HTML resultante
 */
function processTransformation($xml_str, $xsl_path, $params=0)
{
    global $def;
    
    $domXml = new DOMDocument("1.0","iso-8859-1");
    $domXml->loadXML($xml_str);

    $domXsl = new DOMDocument("1.0","iso-8859-1");
    $domXsl->load($xsl_path);

    $proc = new XSLTProcessor();
    $proc->importStylesheet($domXsl);

    foreach ( $def as $param => $value){
        $proc->setParameter('', $param, $value );
    }

    if($params){
        foreach($params as $param => $value){
            $proc->setParameter('',$param,$value);
        }
    }

    $result = $proc->transformToXML($domXml);
    return $result;
}

function putDoc ( $putDocURL, $docContent )
{
	$ret = false;

	$fp = fopen($putDocURL,"w"); 
	if ( $fp )
	{
		$docContent = str_replace("encoding=\"UTF-8\"","encoding=\"ISO-8859-1\"",$docContent);
		$ret = fwrite($fp,$docContent);
		fclose($fp);
	}

	return $ret;
}

function xmlList ( $formVars )
{
	global $xmlForm;
	global $xml;
	global $xsl;
	$xmlParameters = array();
	for ($i = 0; $i < count($xml); $i++)
	{
		$appendFormVars = isset($xmlForm[$i]) && $xmlForm[$i] == "yes";
		if (!$appendFormVars && in_array("yes", (array) $xmlForm) && $xml[$i] != "GET" && $xml[$i] != "POST" && strrpos($xml[$i], "?") !== false)
		{
			$appendFormVars = true;
		}

		if ( $appendFormVars && $xml[$i] != "GET" && $xml[$i] != "POST" )
		{
			$xml[$i] .= $formVars;
		}
		$docURLname = docURL($xml[$i]);
		$xmlParameters[$i] = "<xml href=\"" . str_replace("&","&amp;",$xml[$i]) . "\"/>";
		$xmlDoc[$i] = "<!-- " . $docURLname . " -->\n" . getDoc($docURLname,false);
	}

	$returnText = "<?xml version=\"1.0\" encoding=\"ISO-8859-1\"?>\n" .
		 		"\n<root>\n" .
				implode("\n",$xmlParameters) .
				"\n<xsl href=\"" . $xsl . "\"/>\n\n" .
				implode("\n\n",$xmlDoc) .
		 		"\n</root>\n";
	
	return $returnText;
}


$xmlDoc = array();
$formVars = "";

foreach ( $_GET as $key => $value )
{
	if ( $key != "xml" && $key != "xmlForm" && $key != "xsl" )
	{
		$formVars .= "|" . $key . "=" . $value;
	}
}

foreach ( $_POST as $key => $value )
{
	if ( $key != "xml" && $key != "xmlForm" && $key != "xsl" )
	{
		$formVars .= "|" . $key . "=" . $value;
	}
}

$xml = $xml ?? ($_GET["xml"] ?? ($_POST["xml"] ?? null));
$xmlForm = $xmlForm ?? ($_GET["xmlForm"] ?? ($_POST["xmlForm"] ?? array()));
$xsl = $xsl ?? ($_GET["xsl"] ?? ($_POST["xsl"] ?? ""));
$debug = $debug ?? ($_GET["debug"] ?? ($_POST["debug"] ?? ""));
$xslSave = $xslSave ?? ($_GET["xslSave"] ?? ($_POST["xslSave"] ?? ""));
$xmlSave = $xmlSave ?? ($_GET["xmlSave"] ?? ($_POST["xmlSave"] ?? ""));

if ( gettype($xml) == "string" )
{
	$xmlString = $xml;
	unset($xml);
	$xml[] = $xmlString;
}

$debug = strtoupper($debug);
if ( $debug == "VERSION"  or !isset($xml))
	die("xmlListT.php 1.4");

$xmlText = xmlList($formVars);
$xsl = docURL($xsl);

/* debug 
print "xsl: " . $xsl;
print "xml: " . $xmlText;
die();
*/


if ( $debug == "XML" )
	die($xmlText);

if ( $debug == "XSL" )
	die($xsl);

if ( $debug == "ROOT" )
	die($documentRoot);

if ( $xslSave != "" )
{
	$xslSaveText = getDoc(docURL($xslSave),true);
	if ( xslt_process_here ($xslSaveText, $xmlText, $result) )
	{
		if ( $xmlSave != "")
		{	
			if ( $debug == "XMLSAVE" )
			{
				echo utf8_decode($result);
				die();
			}
			if ( !putDoc(docURL($xmlSave),utf8_decode($result)) )
			{
				echo "<pre>putDoc error: $xmlSave</pre>";
			}
			else
			{
				$xmlText = xmlList($formVars);
			}
		}
	}
	else
	{
		errorTransformation();
	}
}

// process xslt transformation
if ( isset($xsl) ){
	 print(processTransformation($xmlText,$xsl));
}	 



?>