<?xml version="1.0" encoding="iso-8859-1"?>

<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="html" encoding="iso-8859-1"/>
	<xsl:include href="direve-global.xsl"/>

	<xsl:template match="dir-module" mode="search">
		<xsl:call-template name="navigation">
			<xsl:with-param name="level" select="'browse level'"/>
		</xsl:call-template>
	</xsl:template>

	<xsl:template match="dir-module" mode="contents">
		<table width="760" border="0" cellspacing="0" cellpadding="0" align="center">
			<tr>
				<td valign="top">
					<xsl:call-template name="title">
						<xsl:with-param name="title" select="'browse title'"/>
						<xsl:with-param name="line_width" select="'350'"/>
					</xsl:call-template>
				</td>
			</tr>
			<tr>
				<td valign="top">
					<p>
						<br/>
						<xsl:call-template name="textinclude">
							<xsl:with-param name="text_id" select="'search'"/>
						</xsl:call-template>
						&#160;
						<xsl:apply-templates select="dir-event/control/expression"/>
						<br/>
						<xsl:call-template name="textinclude">
							<xsl:with-param name="text_id" select="'found events'"/>
						</xsl:call-template>
						&#160;
						<xsl:apply-templates select="dir-event/control/total"/>
					</p>
					<xsl:apply-templates select="dir-event/event"/>
				</td>
			</tr>
		</table>
	</xsl:template>

   <xsl:template match="event">
		<xsl:variable name="pos" select="position()"/>

		<p>
			<xsl:apply-templates select="start-date" mode="month">
				<xsl:with-param name="previous-year-month" select="substring(../event[$pos - 1]/start-date,1,6)"/>
			</xsl:apply-templates>
		</p>
		<ul class="lista">
			<li>
				<xsl:apply-templates select="start-date"/>
				<br/>
				<xsl:apply-templates select="name"/>
				<br/>
				<xsl:apply-templates select="." mode="place"/>
				<br/>
				<xsl:apply-templates select="." mode="more"/>
		   </li>
		</ul>
	</xsl:template>
	
	<xsl:template match="start-date" mode="month">
		<xsl:param name="previous-year-month" select="'200201'"/>
	
		<xsl:variable name="start-month" select="substring(.,5,2)"/>
		<xsl:variable name="start-year" select="substring(.,1,4)"/>
		<xsl:variable name="start-year-month" select="concat($start-year,$start-month)"/>

		<xsl:variable name="start-month-show">
			<xsl:call-template name="translate-month">
				<xsl:with-param name="month" select="$start-month"/>
			</xsl:call-template>
		</xsl:variable>		
		
		<xsl:if test="$start-year-month != $previous-year-month">
			<xsl:if test="$start-year-month &lt; $previous-year-month">
				<hr/>
				<xsl:call-template name="textinclude">
					<xsl:with-param name="text_id" select="'previous events'"/>
					<xsl:with-param name="class" select="'title'"/>
				</xsl:call-template>
				<br/>
				<br/>
			</xsl:if>
			<span class="date">
				<xsl:value-of select="concat($start-month-show,' ',$start-year)"/>
			</span>
		</xsl:if>
   </xsl:template>	

	<xsl:template match="expression">
		<b><xsl:apply-templates select="words | select1 | key"/></b>
	</xsl:template>	
	
	<xsl:template match="total">
		<b><xsl:value-of select="."/></b>
	</xsl:template>

   <xsl:template match="select1">
		<xsl:if test="../words"> / </xsl:if>
		<xsl:apply-templates/>
   </xsl:template>	

</xsl:stylesheet>
