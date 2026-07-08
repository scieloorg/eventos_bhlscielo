<?php

class XSLTransformer
{
    var $xsl = "";
    var $xml = "";
    var $output = "";
    var $error = "";
    var $errorcode = 0;

    function __construct()
    {
    }

    function destroy()
    {
    }

    function setOutput($string)
    {
        $this->output = $string;
    }

    function getOutput()
    {
        return $this->output;
    }

    function setXml($xml)
    {
        if ($this->isXmlContent($xml)) {
            $this->xml = $xml;
            return true;
        }

        $doc = new docReader($xml);
        $content = $doc->getString();
        if ($content !== "") {
            $this->xml = $content;
            return true;
        }

        $this->setError("Could not open $xml");
        return false;
    }

    function setXsl($uri)
    {
        $doc = new docReader($uri);
        $content = $doc->getString();
        if ($content !== "") {
            $this->xsl = $content;
            return true;
        }

        $this->setError("Could not open $uri");
        return false;
    }

    function isXmlContent($xml)
    {
        return strncmp($xml, "<?xml", 5) === 0;
    }

    function transform()
    {
        $domXml = new DOMDocument();
        $domXsl = new DOMDocument();

        if (!$domXml->loadXML($this->xml)) {
            $this->setError("Invalid XML content");
            $this->setErrorCode(1);
            return;
        }

        if (!$domXsl->loadXML($this->xsl)) {
            $this->setError("Invalid XSL content");
            $this->setErrorCode(2);
            return;
        }

        $processor = new XSLTProcessor();
        $processor->importStylesheet($domXsl);
        $output = $processor->transformToXML($domXml);

        if ($output === false) {
            $this->setError("XSL transformation failed");
            $this->setErrorCode(3);
            return;
        }

        $this->setOutput($output);
        $this->setError("");
        $this->setErrorCode(0);
    }

    function setError($string)
    {
        $this->error = $string;
    }

    function getError()
    {
        return $this->error;
    }

    function setErrorCode($string)
    {
        $this->errorcode = $string;
    }

    function getErrorCode()
    {
        return $this->errorcode;
    }
}

class docReader
{
    var $string = "";
    var $type = "";
    var $uri = "";
    var $bignum = 3500000;

    function __construct($uri)
    {
        $this->setUri($uri);
        $this->setType();

        $fp = fopen($this->getUri(), "r");
        if (!$fp) {
            return;
        }

        if ($this->getType() == "file") {
            $length = filesize($this->getUri());
            $this->setString(fread($fp, $length));
        } else {
            $this->setString(stream_get_contents($fp));
        }

        fclose($fp);
    }

    function isFile($uri)
    {
        return strstr($uri, "http://") !== $uri && strstr($uri, "https://") !== $uri;
    }

    function setUri($string)
    {
        $this->uri = $string;
    }

    function getUri()
    {
        return $this->uri;
    }

    function setString($string)
    {
        $this->string = $string;
    }

    function getString()
    {
        return $this->string;
    }

    function setType()
    {
        $this->type = $this->isFile($this->uri) ? "file" : "url";
    }

    function getType()
    {
        return $this->type;
    }
}
?>
