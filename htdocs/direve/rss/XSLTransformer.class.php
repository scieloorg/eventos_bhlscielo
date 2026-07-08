<?php

class XSLTransformer
{
    var $xsl = "";
    var $xml = "";
    var $output = "";
    var $error = 0;
    var $parameters = array();

    function __construct()
    {
    }

    function setParameters($parameters)
    {
        $this->parameters = is_array($parameters) ? $parameters : array();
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

        if (!$domXml->loadXML($this->xml) || !$domXsl->loadXML($this->xsl)) {
            $this->setError("Invalid XML or XSL content");
            return;
        }

        $processor = new XSLTProcessor();
        $processor->importStylesheet($domXsl);

        foreach ($this->parameters as $name => $value) {
            $processor->setParameter("", $name, $value);
        }

        $result = $processor->transformToXML($domXml);
        if ($result === false) {
            $this->setError("XSL transformation failed");
            return;
        }

        $this->output = $result;
        $this->error = 0;
    }

    function getOutput()
    {
        return $this->output;
    }

    function setError($error)
    {
        $this->error = $error;
    }

    function getError()
    {
        return $this->error;
    }
}
?>
