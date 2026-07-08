<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:fo="http://www.w3.org/1999/XSL/Format">

<!--
File Name:variaveis.xsl
Created Date:26/04/2002
Updated Date:23/09/2009
Version:1.0
Created By Christian T
Updated by:Fabio Montefuscolo
Description:
xml de variaveis que atuam como path dentro de outros xml's executados fora do escopo. Control-content junta os 3 para chamar o apply desde a raiz.-->

    <xsl:param name="DOCUMENT_ROOT" select="''"/>
    <xsl:param name="PATH_DATA" select="''"/>
    <xsl:param name="PATH_DATABASE" select="''"/>
    <xsl:param name="SERVERNAME" select="''"/>

	<xsl:variable name="LANG" select="//http-info/cgi/lang"/>
	<xsl:variable name="CONTROL-XML" select="concat($PATH_DATABASE,'admDireve/xml/',$LANG,'/dir_adm.xml')"/>
	<xsl:variable name="CONTROL-CONTENT" select="document($CONTROL-XML)"/>
	<xsl:variable name="IYP-RESULT" select="//iyp"/>
	<!--
	<xsl:variable name="REQUEST_URI" select="//http-info/server/REQUEST_URI"/>
	-->
	<xsl:variable name="XML_URI" select="//http-info/cgi/xml"/>
	<xsl:variable name="XSL_URI" select="//http-info/cgi/xsl"/>
	<xsl:variable name="EXPR_STRING" select="//http-info/cgi/expr"/>
	<xsl:variable name="SCRIPT_NAME" select="//http-info/server/SCRIPT_NAME"/>



<!--xsl:param name="CGI_PARAMS"><xsl:apply-templates select="//cgi/node()[name()='lang' or name()='user_type']" mode="link"/>&amp;xml_back=<xsl:if test="not(//cgi/xml_back)"><xsl:value-of select="//cgi/xml"/></xsl:if><xsl:value-of select="//cgi/xml_back"/>&amp;xsl_back=<xsl:value-of select="$CONTROL-CONTENT//functions/item[@type='home']/item/item[@name='xsl']/@value"/>&amp;script_back=<xsl:value-of select="$CONTROL-CONTENT//functions/item[@type='home']/@action"/></xsl:param-->

<xsl:param name="CGI_PARAMS"><xsl:apply-templates select="//cgi/node()[name()='lang' or name()='user_type' or name()='login']" mode="link"/>&amp;xml_back=<xsl:if test="not(//cgi/xml_back)"><xsl:value-of select="//cgi/xml"/></xsl:if><xsl:value-of select="//cgi/xml_back"/></xsl:param>

<xsl:param name="HTTP_HOST" select="//HTTP_HOST"/>
<xsl:param name="CGI" select="//cgi"/>
<xsl:param name="op"  select="//cgi/function"/>
<xsl:param name="user"  select="//cgi/user_type"/>
<xsl:param name="login"  select="//cgi/login"/>
<xsl:param name="function"  select="$CONTROL-CONTENT//functions/item[@type=$op]"/>

<xsl:param name="SYSTEM_STATUS" select="document($CONTROL-CONTENT//attach-list/attach[@id='system']/@file)//status"/>


<xsl:param name= "border" select="0"/>
</xsl:stylesheet>
