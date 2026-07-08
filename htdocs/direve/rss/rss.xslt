<?xml version="1.0" encoding="ISO-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
	<xsl:output method="xml" indent="yes" encoding="ISO-8859-1"/>	
	<xsl:param name="hostname"/>
        <xsl:param name="sitename"/>
	<xsl:param name="description"/>
	<xsl:param name="img_url"/>
	<xsl:param name="img_title"/>
	<xsl:param name="img_link"/>
	<xsl:param name="htdocs"/>
	<xsl:param name="lang"/>
	<xsl:param name="texts" select="document(concat('file://',$htdocs,'/languages/xml/',$lang,'/define.xml'))/root/texts"/>
	<xsl:template match="/">
		<xsl:element name="rss" use-attribute-sets="set1">
			<xsl:element name="channel">
				<!--xsl:element name="title">
					<xsl:value-of select="$sitename"/>
				</xsl:element-->
				<!--
				<xsl:element name="link">
					<xsl:call-template name="xml"/>
				</xsl:element>
				-->
				<xsl:element name="description">
					<xsl:value-of select="$description"/>
				</xsl:element>
				<!--xsl:element name="image">
					<xsl:element name="url">
						<xsl:value-of select="$img_url"/>
					</xsl:element>
					<xsl:element name="title">
						<xsl:value-of select="$img_title"/>
					</xsl:element>
					<xsl:element name="link">
						<xsl:value-of select="$img_link"/>
					</xsl:element>
				</xsl:element-->
				<xsl:apply-templates select="//next-list"/>
			</xsl:element>
		</xsl:element>
	</xsl:template>
	<!-- templastes para a tag item -->
	<xsl:template match="next-list">
		<xsl:apply-templates select="event[position() &lt; 6]"/>
	</xsl:template>
	<xsl:template match="date-list">
		<xsl:apply-templates select="item"/>
	</xsl:template>
	<xsl:template match="event">
		<xsl:element name="item">			
			<xsl:apply-templates select="name"/>
			<xsl:apply-templates select="card-id"/>
			<xsl:element name="description"/>
		</xsl:element>
	</xsl:template>
	<xsl:template match="name">
		<xsl:element name="title">
			<xsl:apply-templates select="../start-date"/>
			<xsl:text>&lt;br&gt;</xsl:text>
			<xsl:value-of select="concat(' ',.)"/>
		</xsl:element>
	</xsl:template>
	<xsl:template match="card-id">
		<xsl:element name="link">
			<xsl:value-of select="concat('http://',$hostname,'/direve/xmlListT.php?xml[]=http://[SERVERNAME]/cgi-bin/wxis.exe/?IsisScript=direve/search.xis|card=',.,'|lang=',$lang,'&amp;xml[]=GET&amp;xsl=xsl/direve-show.xsl&amp;lang=',$lang)"/>
		</xsl:element>
	</xsl:template>
	<!-- cabecalho da rss -->
	<xsl:attribute-set name="set1">
		<xsl:attribute name="version">2.0</xsl:attribute>
	</xsl:attribute-set>
	<xsl:template name="xml">
		<xsl:value-of select="concat('http://',$hostname,'/direve')"/>
	</xsl:template>
	<!-- other templates -->
	<xsl:template match="start-date">
		<xsl:variable name="start-day" select="substring(.,7,2)"/>
		<xsl:variable name="start-month" select="substring(.,5,2)"/>
		<xsl:variable name="start-year" select="substring(.,1,4)"/>
		<xsl:variable name="sep" select="' - '"/>
		<xsl:variable name="end-day" select="substring(../end-date,7,2)"/>
		<xsl:variable name="end-month" select="substring(../end-date,5,2)"/>
		<xsl:variable name="end-year" select="substring(../end-date,1,4)"/>
		<xsl:variable name="start-month-show">
			<xsl:call-template name="translate-month">
				<xsl:with-param name="month" select="$start-month"/>
			</xsl:call-template>
		</xsl:variable>
		<xsl:variable name="end-month-show">
			<xsl:call-template name="translate-month">
				<xsl:with-param name="month" select="$end-month"/>
			</xsl:call-template>
		</xsl:variable>
		<xsl:choose>
			<xsl:when test="$start-year = $end-year and $start-month = $end-month">
					<xsl:value-of select="concat($start-day,$sep,$end-day,' ',$end-month-show,' ',$end-year)"/>
			</xsl:when>
			<xsl:when test="$start-year = $end-year and $start-month != $end-month">
					<xsl:value-of select="concat($start-day,' ',$start-month-show,$sep,$end-day,' ',$end-month-show,' ',$end-year)"/>
			</xsl:when>
			<xsl:otherwise>
					<xsl:value-of select="concat($start-day,' ',$start-month-show,' ',$start-year,$sep,$end-day,' ',$end-month-show,' ',$end-year)"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<xsl:template name="translate-month">
		<xsl:param name="month"/>
		<xsl:choose>
			<xsl:when test="$month = 01">
				<xsl:call-template name="textinclude">
					<xsl:with-param name="text_id" select="'january'"/>
					<xsl:with-param name="class" select="'month'"/>
				</xsl:call-template>
			</xsl:when>
			<xsl:when test="$month = 02">
				<xsl:call-template name="textinclude">
					<xsl:with-param name="text_id" select="'february'"/>
					<xsl:with-param name="class" select="'month'"/>
				</xsl:call-template>
			</xsl:when>
			<xsl:when test="$month = 03">
				<xsl:call-template name="textinclude">
					<xsl:with-param name="text_id" select="'march'"/>
					<xsl:with-param name="class" select="'month'"/>
				</xsl:call-template>
			</xsl:when>
			<xsl:when test="$month = 04">
				<xsl:call-template name="textinclude">
					<xsl:with-param name="text_id" select="'april'"/>
					<xsl:with-param name="class" select="'month'"/>
				</xsl:call-template>
			</xsl:when>
			<xsl:when test="$month = 05">
				<xsl:call-template name="textinclude">
					<xsl:with-param name="text_id" select="'may'"/>
					<xsl:with-param name="class" select="'month'"/>
				</xsl:call-template>
			</xsl:when>
			<xsl:when test="$month = 06">
				<xsl:call-template name="textinclude">
					<xsl:with-param name="text_id" select="'june'"/>
					<xsl:with-param name="class" select="'month'"/>
				</xsl:call-template>
			</xsl:when>
			<xsl:when test="$month = 07">
				<xsl:call-template name="textinclude">
					<xsl:with-param name="text_id" select="'july'"/>
					<xsl:with-param name="class" select="'month'"/>
				</xsl:call-template>
			</xsl:when>
			<xsl:when test="$month = 08">
				<xsl:call-template name="textinclude">
					<xsl:with-param name="text_id" select="'august'"/>
					<xsl:with-param name="class" select="'month'"/>
				</xsl:call-template>
			</xsl:when>
			<xsl:when test="$month = 09">
				<xsl:call-template name="textinclude">
					<xsl:with-param name="text_id" select="'september'"/>
					<xsl:with-param name="class" select="'month'"/>
				</xsl:call-template>
			</xsl:when>
			<xsl:when test="$month = 10">
				<xsl:call-template name="textinclude">
					<xsl:with-param name="text_id" select="'october'"/>
					<xsl:with-param name="class" select="'month'"/>
				</xsl:call-template>
			</xsl:when>
			<xsl:when test="$month = 11">
				<xsl:call-template name="textinclude">
					<xsl:with-param name="text_id" select="'november'"/>
					<xsl:with-param name="class" select="'month'"/>
				</xsl:call-template>
			</xsl:when>
			<xsl:when test="$month = 12">
				<xsl:call-template name="textinclude">
					<xsl:with-param name="text_id" select="'december'"/>
					<xsl:with-param name="class" select="'month'"/>
				</xsl:call-template>
			</xsl:when>
		</xsl:choose>
	</xsl:template>
	<!-- text include -->
	<xsl:template name="textinclude">
		<xsl:param name="text_id"/>
		<xsl:param name="class"/>
		<xsl:param name="width"/>
		<xsl:param name="height"/>
		<xsl:choose>
			<xsl:when test="string-length($texts/text[@id = $text_id]/@img) >= 1">
				<xsl:element name="img">
					<xsl:attribute name="src"><xsl:value-of select="$texts/text[@id = $text_id]/@img"/></xsl:attribute>
					<xsl:attribute name="border">0</xsl:attribute>
					<xsl:if test="string-length($height) >= 1">
						<xsl:attribute name="height"><xsl:value-of select="$height"/></xsl:attribute>
					</xsl:if>
					<xsl:if test="string-length($width) >= 1">
						<xsl:attribute name="width"><xsl:value-of select="$width"/></xsl:attribute>
					</xsl:if>
					<xsl:if test="string-length($texts/text[@id = $text_id]/text()) >= 1">
						<xsl:attribute name="alt"><xsl:value-of select="$texts/text[@id = $text_id]/text()"/></xsl:attribute>
					</xsl:if>
				</xsl:element>
			</xsl:when>
			<xsl:otherwise>
				<xsl:choose>
					<xsl:when test="string-length($class) >= 1">
						<span class="{$class}">
							<xsl:copy-of select="$texts/text[@id = $text_id]/* | $texts/text[@id = $text_id]/text()"/>
						</span>
					</xsl:when>
					<xsl:otherwise>
						<xsl:copy-of select="$texts/text[@id = $text_id]/* | $texts/text[@id = $text_id]/text()"/>
					</xsl:otherwise>
				</xsl:choose>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
</xsl:stylesheet>
