<?xml version="1.0" encoding="ISO-8859-1"?>

<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="html" encoding="iso-8859-1"/>
	<xsl:output method="text"/>

	<xsl:variable name="cgi" select="/root/http-info/cgi"/>
	<xsl:variable name="user" select="$cgi/user"/>
	<xsl:variable name="password" select="$cgi/password"/>

	<xsl:template match="/">
		<xsl:apply-templates select="root/users/user[@name = $user and @password = $password]"/>
		<xsl:if test="not(root/users/user[@name = $user and @password = $password])">
			<xsl:value-of select="'fatal_user'"/>
		</xsl:if>
	</xsl:template>

	<xsl:template match="user">
		<xsl:value-of select="concat('&amp;user_type=',@type)"/>
	</xsl:template>

	<xsl:template match="user[@available = 'no']">
		<xsl:value-of select="'fatal_user'"/>
	</xsl:template>

</xsl:stylesheet>