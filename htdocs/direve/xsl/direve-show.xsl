<?xml version="1.0" encoding="iso-8859-1"?>

<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="html" encoding="iso-8859-1"/>
	<xsl:include href="direve-global.xsl"/>

	<xsl:template match="dir-module" mode="search">
		<xsl:call-template name="navigation">
			<xsl:with-param name="level" select="'show level'"/>
		</xsl:call-template>
	</xsl:template>

	<xsl:template match="dir-module" mode="contents">
		<table width="760" border="0" cellspacing="0" cellpadding="0" align="center">
			<tr>
				<td width="760" valign="top">
					<xsl:call-template name="title">
						<xsl:with-param name="title" select="'about event'"/>
						<xsl:with-param name="line_width" select="'350'"/>
					</xsl:call-template>
					<xsl:apply-templates select="dir-event/event"/> 
				</td>
			</tr>
		</table>
	</xsl:template>

	<xsl:template match="event">
		<xsl:apply-templates select="start-date"/>
		<br/>
		<xsl:apply-templates select="name"/>
		<p>
			<xsl:apply-templates select="place"/>
			<xsl:apply-templates select="." mode="place"/>
		</p>
		<table width="100%" border="0" cellspacing="0" cellpadding="8">
			<xsl:call-template name="line">
				<xsl:with-param name="label" select="'promoter'"/>
				<xsl:with-param name="element-name" select="'promoter'"/>
			</xsl:call-template>
			<xsl:call-template name="line">
				<xsl:with-param name="label" select="'phone'"/>
				<xsl:with-param name="prefix-value" select="''"/>
				<xsl:with-param name="element-name" select="'phone'"/>
			</xsl:call-template>
			<xsl:call-template name="line">
				<xsl:with-param name="label" select="'fax'"/>
				<xsl:with-param name="prefix-value" select="concat('(',ddd,') ')"/>
				<xsl:with-param name="element-name" select="'fax'"/>
			</xsl:call-template>
			<xsl:call-template name="line">
				<xsl:with-param name="label" select="'e-mail'"/>
				<xsl:with-param name="element-name" select="'e-mail'"/>
			</xsl:call-template>
			<xsl:call-template name="line">
				<xsl:with-param name="label" select="'thematic area'"/>
				<xsl:with-param name="element-name" select="'subject'"/>
			</xsl:call-template>
			<xsl:call-template name="line">
				<xsl:with-param name="label" select="'specific subjects'"/>
				<xsl:with-param name="element-name" select="'speciality'"/>
			</xsl:call-template>
			<xsl:call-template name="line">
				<xsl:with-param name="label" select="'type'"/>
				<xsl:with-param name="element-name" select="'type'"/>
			</xsl:call-template>
			<xsl:call-template name="line">
				<xsl:with-param name="label" select="'oficial language'"/>
				<xsl:with-param name="element-name" select="'language'"/>
			</xsl:call-template>
			<xsl:call-template name="line">
				<xsl:with-param name="label" select="'target'"/>
				<xsl:with-param name="element-name" select="'target'"/>
			</xsl:call-template>
			<xsl:call-template name="line">
				<xsl:with-param name="label" select="'parallel events'"/>
				<xsl:with-param name="element-name" select="'parallel'"/>
			</xsl:call-template>
			<xsl:call-template name="line">
				<xsl:with-param name="label" select="'observation'"/>
				<xsl:with-param name="element-name" select="'observations'"/>
			</xsl:call-template>
		</table>
   </xsl:template>	

   <xsl:template match="name">
		<xsl:choose>
			<xsl:when test="../name-link">
				<a class="name" href="{../name-link}"><xsl:value-of select="."/></a>
			</xsl:when>
			<xsl:otherwise>
				<span class="name">
					<xsl:value-of select="."/>
				</span>
			</xsl:otherwise>
		</xsl:choose>
   </xsl:template>	
				
   <xsl:template name="line">
		<xsl:param name="label"/>
		<xsl:param name="prefix-value"/>
		<xsl:param name="element-name"/>
	
		<xsl:if test="*[name() = $element-name]">
			<tr>
				<td width="22%" valign="top" align="right">
					<b>
						<xsl:call-template name="textinclude">
							<xsl:with-param name="text_id" select="$label"/>
						</xsl:call-template>
					</b>
				</td>
				<td width="78%" class="corpo" valign="top">
					<xsl:value-of select="$prefix-value"/>
					<xsl:apply-templates select="*[name() = $element-name]" mode="mult-line"/>
				</td>
			</tr>
		</xsl:if>
	</xsl:template>	

   <xsl:template match="*" mode="mult-line">
		<xsl:if test="position() &gt; 1"><br/></xsl:if>
		<xsl:apply-templates select="."/>
   </xsl:template>	

   <xsl:template match="language" mode="mult-line">
		<xsl:if test="position() &gt; 1"><br/></xsl:if>
		<xsl:choose>
			<xsl:when test=". = 'es'">
				<xsl:call-template name="textinclude">
					<xsl:with-param name="text_id" select="'spanish'"/>
				</xsl:call-template>
			</xsl:when>
			<xsl:when test=". = 'pt'">
				<xsl:call-template name="textinclude">
					<xsl:with-param name="text_id" select="'portuguese'"/>
				</xsl:call-template>
			</xsl:when>
			<xsl:when test=". = 'en'">
				<xsl:call-template name="textinclude">
					<xsl:with-param name="text_id" select="'english'"/>
				</xsl:call-template>
			</xsl:when>
			<xsl:when test=". = 'fr'">
				<xsl:call-template name="textinclude">
					<xsl:with-param name="text_id" select="'french'"/>
				</xsl:call-template>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="."/>
			</xsl:otherwise>
		</xsl:choose>
   </xsl:template>	

</xsl:stylesheet>
