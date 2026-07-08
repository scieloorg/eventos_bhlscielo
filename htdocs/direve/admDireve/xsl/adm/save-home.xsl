<?xml version="1.0" encoding="ISO-8859-1"?>

<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="html" encoding="iso-8859-1"/>
	<xsl:include href="../home.xsl"/>

	<xsl:template match="*" mode="tab-click">
		<a href="{concat('/html/',$lang,'/',@href,'.html')}"><xsl:apply-templates select="@img"/><xsl:apply-templates select="text()"/></a>
	</xsl:template>

</xsl:stylesheet>

