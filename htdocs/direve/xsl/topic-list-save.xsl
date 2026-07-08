<?xml version="1.0" encoding="ISO-8859-1"?>

<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="html" encoding="iso-8859-1"/>
	<xsl:output method="xml"/>

	<xsl:variable name="xmlBuffer" select="/root/http-info/cgi/xmlBuffer"/>
	<xsl:variable name="xmlDoc" select="concat(/root/http-info/cgi/xmlSave)"/>
	
	<xsl:template match="/">
		<xsl:apply-templates select="document($xmlDoc)/*"/>
	</xsl:template>

	<xsl:template match="* | @* | text() | comment()">
		<xsl:copy>
			<xsl:apply-templates select="* | @* | text() | comment()"/>
		</xsl:copy>
	</xsl:template>

	<xsl:template match="topic-list">
		<topic-list>
			<xsl:apply-templates select="$xmlBuffer/row"/>
		</topic-list>
	</xsl:template>

	<xsl:template match="row">
		<topic title="{title}" key="{key}"/>
	</xsl:template>

</xsl:stylesheet>