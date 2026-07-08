<?xml version="1.0" encoding="ISO-8859-1"?>

<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="html" encoding="iso-8859-1"/>
	<xsl:include href="tree.xsl"/>

	<xsl:template match="*" mode="script"/>

	<xsl:template match="*" mode="form">
		<form name="formPage" action="{$xml2html}" method="post">
			<xsl:apply-templates/>
		</form>
	</xsl:template>

	<xsl:template match="flag">
		<xsl:variable name="find-flag" select="@name"/>
		<xsl:variable name="flag-found" select="$cgi/buffer/*[name() = $find-flag]"/>
	
		<xsl:apply-templates select="." mode="flag-show">
			<xsl:with-param name="curr-value" select="$flag-found"/>
		</xsl:apply-templates>
	</xsl:template>

	<xsl:template match="change">
		<table width="100%" class="change">
			<tr valign="top">
				<td>
					<br/>
					<ul>
						<xsl:apply-templates/>
					</ul>
				</td>
			</tr>
		</table>
	</xsl:template>

	<xsl:template match="item[@edit]">
		<li type="disc">
			<xsl:apply-templates select="text()"/><br/>
			<xsl:apply-templates select="." mode="edit"/>
			<br/>
		</li>
	</xsl:template>

	<xsl:template match="item[@edit = 'hidden']">
		<xsl:variable name="find-name" select="@name"/>

		<input type="hidden" name="{@name}" value="{@value}{$cgi/buffer/*[name() = $find-name]}"/>
	</xsl:template>

	<xsl:template match="item[@edit = 'text' or @edit = 'password']" mode="edit">
		<xsl:variable name="find-name" select="@name"/>
	
		<input type="{@edit}" name="{@name}" value="{$cgi/buffer/*[name() = $find-name]}" size="40"/><br/>
	</xsl:template>

	<xsl:template match="item[@edit = 'textarea']" mode="edit">
		<xsl:variable name="find-name" select="@name"/>
	
		<textarea cols="40" rows="5" name="{@name}"><xsl:apply-templates select="$cgi/buffer/*[name() = $find-name]" mode="copy"/><xsl:value-of select="' '"/></textarea><br/>
	</xsl:template>

	<xsl:template match="item[@edit = 'select']" mode="edit">
		<xsl:variable name="find-name" select="@name"/>
	
		<select name="{@name}" size="1">
			<xsl:apply-templates select="option" mode="option"/>
		</select><br/>
	</xsl:template>

	<xsl:template match="*" mode="option">
		<xsl:variable name="find-name" select="parent::node()/@name"/>

		<xsl:element name="option">
			<xsl:attribute name="value"><xsl:value-of select="@value"/></xsl:attribute>
			<xsl:if test="@value = $cgi/buffer/*[name() = $find-name]">
				<xsl:attribute name="selected"></xsl:attribute>
			</xsl:if>
			<xsl:apply-templates/>
		</xsl:element>
	</xsl:template>
	
	<xsl:template match="@*" mode="copy-of">
		<xsl:attribute name="{name()}"><xsl:value-of select="."/></xsl:attribute>
	</xsl:template>

	<xsl:template match="item[@edit = 'group']">
		<li type="disc">
			<xsl:apply-templates select="text()"/><br/>
			<ul>
				<br/>
				<xsl:apply-templates select="item"/>
			</ul>
		</li>	
	</xsl:template>

	<xsl:template match="item[@edit = 'group-id']">
		<xsl:apply-templates select="document(@file)/collection//item[meta-search/@base-search-url]" mode="info-source"/>
	</xsl:template>

	<xsl:template match="item" mode="info-source">
		<xsl:variable name="find-id" select="concat('info-source-id_',@id)"/>

		<li type="disc">
			<xsl:apply-templates select="text()"/><br/>
			<input type="text" name="info-source-id_{@id}" value="{$cgi/buffer/*[name() = $find-id]}" size="40"/><br/>
			<br/>
		</li>
	</xsl:template>

</xsl:stylesheet>

