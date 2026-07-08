<?xml version="1.0" encoding="ISO-8859-1"?>

<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="html" encoding="iso-8859-1"/>
	<xsl:include href="tree.xsl"/>

	<xsl:variable name="find-element" select="/root/adm/page[@id = $page]/edit/tree-edit/@element"/>
	<xsl:variable name="doc-edit" select="/root/adm/page[@id = $page]/edit/tree-edit/@xml"/>

	<xsl:template match="*" mode="form-save">	   
		<input type="hidden" name="xmlSave" value="{$doc-edit}"/>
		<input type="hidden" name="xslSave" value="{$xsl-path}save.xsl"/>
	</xsl:template>

	<xsl:template match="user" mode="array">
		"<xsl:element name="name"><xsl:value-of select="@name"/></xsl:element>" +
		"<xsl:element name="type"><xsl:value-of select="@type"/></xsl:element>" +
		"<xsl:element name="password"><xsl:value-of select="@password"/></xsl:element>",
	</xsl:template>

	<xsl:template match="user" mode="option">
		<option value="0"><xsl:value-of select="@name"/></option>
	</xsl:template>

</xsl:stylesheet>

