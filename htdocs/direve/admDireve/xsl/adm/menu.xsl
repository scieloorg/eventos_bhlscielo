<?xml version="1.0" encoding="ISO-8859-1"?>

<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="html" encoding="iso-8859-1"/>
	<xsl:output method="xml" indent="no" omit-xml-declaration="yes"/>

    <xsl:param name="PATH_DATABASE" select="''"/>

    <xsl:variable name="xml2html" select="'/direve/xmlRoot.php'"/>
	<xsl:variable name="cgi" select="/root/http-info/cgi"/>
	<xsl:variable name="lang" select="$cgi/lang"/>
    
	<xsl:variable name="location" select="'/'"/>
	<xsl:variable name="relative-location" select="substring-after($location,'/')"/>
	<xsl:variable name="image-location" select="concat($location,'image/',$lang,'/adm/')"/>
	<xsl:variable name="doc-name" select="concat($PATH_DATABASE,'admDireve/xml/',$lang,'/bvs.xml')"/>
	<xsl:variable name="doc-xml" select="document($doc-name)"/>
	<xsl:variable name="xsl-path" select="concat($relative-location,'admDireve/xsl/adm/')"/>

	<xsl:template match="/">
		<xsl:apply-templates select="root/adm/page[@id = 'menu']" mode="html"/>
	</xsl:template>

	<xsl:template match="*" mode="html">
		<html>
			<xsl:apply-templates select="." mode="head"/>
			<xsl:apply-templates select="." mode="body"/>
		</html>
	</xsl:template>

	<xsl:template match="*" mode="head">
		<head>
			<xsl:apply-templates select="." mode="title"/>
			<xsl:apply-templates select="." mode="style"/>
			<xsl:apply-templates select="." mode="script"/>
		</head>
	</xsl:template>

	<xsl:template match="*" mode="title">
		<title><xsl:apply-templates select="@title"/></title>
	</xsl:template>

	<xsl:template match="*" mode="style">
		<link rel="stylesheet" href="{$location}direve/admDireve/css/{@css}" type="text/css"/>
	</xsl:template>

	<xsl:template match="*" mode="script">
		<script language="JavaScript" src="{$location}direve/admDireve/js/menu.js">
			/* não deletar NUNCA este comentário */
		</script>
	</xsl:template>

	<xsl:template match="message">
		<xsl:value-of select="concat('msgArray[',position(),'] = ','&quot;',@text,'&quot;',';')"/>
	</xsl:template>

	<xsl:template match="*" mode="body">
		<body>
			<xsl:apply-templates select="." mode="form"/>
		</body>
	</xsl:template>

	<xsl:template match="*" mode="form">
		<form name="formPage" action="{$xml2html}" method="post">
			<xsl:apply-templates select="$cgi/*" mode="hidden"/>
			<input type="hidden" name="buffer" value=""/>
			<xsl:apply-templates/>
		</form>
		<form name="formPreview" action="/preview.php" method="post" target="preview">
			<input type="hidden" name="lang" value="{$lang}"/>
		</form>
	</xsl:template>

	<xsl:template match="*" mode="hidden">
		<input type="hidden" name="{name()}" value="{.}"/>
	</xsl:template>

	<xsl:template match="identification">
		<span class="identification">
			<center>
				<xsl:apply-templates select="@title"/>
				<xsl:apply-templates select="$doc-xml/bvs/identification/item" mode="hyphened"/>
			</center>
		</span>
	</xsl:template>

	<xsl:template match="bar">
		<hr size="1" noshade=""/>
		<table width="100%" border="0" cellpadding="4" cellspacing="0" class="bar">
			<tr valign="top">
				<td align="left" valign="middle">
					<xsl:apply-templates select="*[not(@align = 'right')]" mode="piped"/>
				</td>
				<td align="right" valign="middle">
					<xsl:apply-templates select="*[@align = 'right']" mode="piped"/>
				</td>
			</tr>
		</table>
		<hr size="1" noshade=""/>
		<br/>
	</xsl:template>

	<xsl:template match="item[@href]">
		<a href="{@href}"><xsl:apply-templates select="text()"/></a>
	</xsl:template>

	<xsl:template match="item[not(@href)]">
		<xsl:apply-templates select="text()"/>
	</xsl:template>

	<xsl:template match="item[@page]">
		<a href="{$xml2html}?xml={$cgi/xml}&amp;xsl={$xsl-path}tree.xsl&amp;lang={$lang}&amp;page={@page}"><xsl:apply-templates select="text()"/></a>
	</xsl:template>

	<xsl:template match="item[@page and @xsl]">
		<a href="{$xml2html}?xml={$cgi/xml}&amp;xsl={$xsl-path}{@xsl}&amp;lang={$lang}&amp;page={@page}"><xsl:apply-templates select="text()"/></a>
	</xsl:template>

	<xsl:template match="item[@file and @adm]">
		<a href="{@adm}"><xsl:apply-templates select="text()"/></a>
	</xsl:template>

	<xsl:template match="item[@file and not(@adm)]">
		<xsl:apply-templates select="text()"/>
	</xsl:template>

	<xsl:template match="*" mode="piped">
		<xsl:if test="position() != 1"><b>|</b></xsl:if>
		<xsl:apply-templates select="."/>
	</xsl:template>

	<xsl:template match="*" mode="hyphened">
		<xsl:if test="position() != 1"> <b>-</b> </xsl:if>
		<xsl:apply-templates select="."/>
	</xsl:template>

	<xsl:template match="item" mode="lined">
		<xsl:apply-templates select="."/><br/>
	</xsl:template>
	
	<xsl:template match="menu">
		<script language="JavaScript">
			parent.frameHidden.menuXSL = "<xsl:value-of select="$cgi/xsl"/>";
		</script>
		<table width="100%" cellpadding="0" cellspacing="12" class="menu">
			<tr valign="top">
				<xsl:apply-templates/>
			</tr>
		</table>
	</xsl:template>

	<xsl:template match="block">
		<td>
			<table width="100%" cellpadding="4" cellspacing="2" class="block">
				<tr>
					<td align="center" class="block-title">
						<xsl:apply-templates select="@title"/>
					</td>
				</tr>
				<tr>
					<td class="block-body">
						<ul>
							<xsl:apply-templates mode="tree"/>
						</ul>
					</td>
				</tr>
			</table>
		</td>
	</xsl:template>

	<xsl:template match="item | attach" mode="tree">
		<li type="disc">
			<xsl:apply-templates select="."/>
			<xsl:if test="*">
				<ul>
					<xsl:apply-templates select="*" mode="tree"/>
				</ul>
			</xsl:if>
		</li>
	</xsl:template>

	<xsl:template match="line" mode="tree">
		<br/><br/>
	</xsl:template>
	
	<xsl:template match="attach[@file and @adm]">
		<a href="javascript:attachW('{@adm}')"><xsl:apply-templates select="." mode="label"/></a>
	</xsl:template>

	<xsl:template match="attach[(@type = 'calls' or @type = 'warnings') and @file and @adm]">
		<a href="{@adm}"><xsl:apply-templates select="." mode="label"/></a>
	</xsl:template>

	<xsl:template match="attach[@file and not(@adm)]">
		<xsl:apply-templates select="." mode="label"/>
	</xsl:template>

	<xsl:template match="attach" mode="label">
		<xsl:apply-templates select="text()"/>
		<xsl:if test="normalize-space(text()) =''">
			<xsl:apply-templates select="@type"/>
		</xsl:if>
	</xsl:template>

	<xsl:template match="doc-list" mode="tree">
		<xsl:variable name="find-element" select="@element"/>

		<xsl:apply-templates select="$doc-xml/bvs/*[name() = $find-element]/*" mode="tree"/>
	</xsl:template>

</xsl:stylesheet>

