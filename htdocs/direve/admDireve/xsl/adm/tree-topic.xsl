<?xml version="1.0" encoding="ISO-8859-1"?>

<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="html" encoding="iso-8859-1"/>
	<xsl:include href="tree-collection.xsl"/>

	<xsl:template match="topic//item" mode="array">
		"<xsl:element name="available"><xsl:value-of select="@available"/></xsl:element>" +
		"<xsl:element name="id"><xsl:value-of select="@id"/></xsl:element>" +
		"<xsl:element name="name"><xsl:value-of select="normalize-space(text())"/></xsl:element>" +
		"<xsl:element name="description"><xsl:apply-templates select="description" mode="copy"/><xsl:value-of select="' '"/></xsl:element>" +
		"<xsl:apply-templates select="meta-search/info-source" mode="array"/>",
		<xsl:apply-templates select="item" mode="array"/>
	</xsl:template>

	<xsl:template match="info-source" mode="array">
		<xsl:element name="info-source-id_{@id}"><xsl:value-of select="@search-parameters"/></xsl:element>
	</xsl:template>

</xsl:stylesheet>

