<?xml version="1.0" encoding="ISO-8859-1"?>

<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="html" encoding="iso-8859-1"/>
	<xsl:include href="tree.xsl"/>

	<xsl:variable name="find-element" select="/root/adm/page[@id = $page]/edit/tree-edit/@element"/>
	<xsl:variable name="doc-edit" select="document($doc-name)/bvs/*[name() = $find-element]/item[@href = $page]/@file"/>

	<xsl:template match="*" mode="form-save">
		<input type="hidden" name="xmlSave" value="{$doc-edit}"/>
		<input type="hidden" name="xslSave" value="{$xsl-path}save.xsl"/>

<!--
<input type="hidden" name="debug" value="xmlSave"/>
-->
	</xsl:template>

	<xsl:template match="tree-edit">
		<xsl:variable name="select" select="document($doc-edit)/*[name() = $page]"/>
	
		<xsl:apply-templates select="$select" mode="next-id"/>
		<xsl:apply-templates select="." mode="select">
			<xsl:with-param name="select" select="$select"/>
		</xsl:apply-templates>
	</xsl:template>

	<xsl:template match="collection | topic" mode="next-id">
		<script language="JavaScript">
			/* não deletar NUNCA este comentário */
			<xsl:apply-templates select="//item[@id != '']" mode="sorted-id">
				<xsl:sort select="@id" data-type="number" order="descending"/>
			</xsl:apply-templates>
			<xsl:if test="not(//item[@id != ''])">
				var nextId = 1;
			</xsl:if>
		</script>
	</xsl:template>

	<xsl:template match="item" mode="sorted-id">
		<xsl:if test="position() = 1">
			var nextId = <xsl:value-of select="@id + 1"/>;
		</xsl:if>
	</xsl:template>

	<xsl:template match="collection//item" mode="array">
		"<xsl:element name="available"><xsl:value-of select="@available"/></xsl:element>" +
		"<xsl:element name="id"><xsl:value-of select="@id"/></xsl:element>" +
		"<xsl:element name="name"><xsl:value-of select="normalize-space(text())"/></xsl:element>" +
		"<xsl:element name="img"><xsl:value-of select="@img"/></xsl:element>" +
		"<xsl:element name="href"><xsl:value-of select="@href"/></xsl:element>" +
		"<xsl:element name="description"><xsl:apply-templates select="description" mode="copy"/><xsl:value-of select="' '"/></xsl:element>" +
		"<xsl:element name="base-search-url"><xsl:value-of select="meta-search/@base-search-url"/></xsl:element>" +
		"<xsl:element name="search-parameters"><xsl:value-of select="meta-search/@search-parameters"/></xsl:element>" +
		"<xsl:element name="base-browse-url"><xsl:value-of select="meta-search/@base-browse-url"/></xsl:element>",
		<xsl:apply-templates select="item" mode="array"/>
	</xsl:template>

</xsl:stylesheet>

