<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet	xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
	<xsl:output method="html" encoding="ISO-8859-1" indent="yes"/>
	<xsl:variable name="cgi" select="/root/get"/>
	<xsl:variable name="lang" select="$cgi/get-lang"/>

    <xsl:param name="DOCUMENT_ROOT" select="''"/>
    <xsl:param name="PATH_DATA" select="''"/>
    <xsl:param name="SERVERNAME" select="''"/>

	<xsl:param name="root" select="'/'"/>
	<xsl:variable name="dir-location" select="'direve'"/>

    <!-- para entender o concat() aqui, leia o arquivo direve.def -->
	<xsl:param name="define" select="document( concat($DOCUMENT_ROOT, $PATH_DATA, 'xml/', $lang, '/define.xml'))/root"/>
	
	<xsl:variable name="transformation" select="'/direve/xmlListT.php'"/>
	<xsl:variable name="xsl-site" select="concat('http://',$SERVERNAME)"/>
	<xsl:variable name="wxis" select="concat($xsl-site,'/cgi-bin/wxis.exe')"/>
	<xsl:variable name="IsisScript-path" select="''"/>
	

	<xsl:variable name="main-xsl" select="'xsl/direve-main.xsl'"/>
	<xsl:variable name="browse-xsl" select="'xsl/direve-browse.xsl'"/>
	<xsl:variable name="search-xis" select="'direve/search.xis'"/>

	<xsl:param name="texts" select="$define/texts"/>

	<xsl:template match="/root">
		<xsl:apply-templates select="dir-module" mode="html"/>
	</xsl:template>
	
	<xsl:template match="dir-module" mode="html">
		<html>
			<xsl:apply-templates select="." mode="head"/>
			<xsl:apply-templates select="." mode="body"/>	
		</html>
	</xsl:template>
	
	<xsl:template match="dir-module" mode="head">
		<head>
			<xsl:apply-templates select="." mode="title"/>
			<xsl:apply-templates select="." mode="style"/>		
			<xsl:apply-templates select="." mode="script"/>
		</head>
	</xsl:template>
	
	<xsl:template match="dir-module" mode="title">
		<title>
			<xsl:call-template name="textinclude">
				<xsl:with-param name="text_id" select="'title'"/>
			</xsl:call-template>
		</title>
	</xsl:template>
	
	<xsl:template match="dir-module" mode="style">
		<xsl:apply-templates select="." mode="css"/>
	</xsl:template>

	<xsl:template match="dir-module" mode="css">
		<link rel="stylesheet" href="{$define/style/css/@href}/{$define/style/css/@name}" type="text/css"/>
	</xsl:template>
	
	<xsl:template match="dir-module" mode="script">
		<script language="JavaScript" src="js/popup.js"></script>
	</xsl:template>

	<xsl:template match="dir-module" mode="body">
		<body>
			<xsl:apply-templates select="." mode="top"/>
			<xsl:apply-templates select="." mode="search"/>
			<xsl:apply-templates select="." mode="contents"/> 
		</body>
	</xsl:template>
	
	<xsl:template match="dir-module" mode="top">
		<table cellpadding="0" cellspacing="0" width="760" align="center" border="0" class="top">
			<tr>
				<td valign="top" class="top_identification" height="61">
					<a href="http://www.bhlscielo.org/">
					<xsl:call-template name="textinclude">
						<xsl:with-param name="text_id" select="'identification'"/>
					</xsl:call-template>
					</a>
				</td>
			</tr>
			<tr>
				<td height="31">
					&#160;&#160;
					<xsl:call-template name="textinclude">
						<xsl:with-param name="text_id" select="'title'"/>
						<xsl:with-param name="class" select="'site_name'"/>
					</xsl:call-template>
					<!--Chamada para o Plugin Indique Eventos -->
					<!--xsl:call-template name="eventSuggestion">
					    <xsl:with-param name="language" select="$lang"/>
					</xsl:call-template-->
				</td>
			</tr>
		</table>
		<xsl:apply-templates select="$define/otherversions"/>
	</xsl:template>
	
	<xsl:template match="parent">
		<xsl:apply-templates select="item" mode="parent"/>
	</xsl:template>
	
	<xsl:template match="item" mode="parent">
		<a href="{@href}">
			<xsl:choose>
				<xsl:when test="string-length(@img) >= 1">
					<img src="{@img}" alt="{.}" border="0"/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="."/>
				</xsl:otherwise>
			</xsl:choose>
		</a>
	</xsl:template>
	
	<xsl:template match="otherversions">
		<table cellpadding="0" cellspacing="0" width="760" align="center" border="0" class="top">
			<tr>
				<td align="right">
					<xsl:apply-templates select="item" mode="otherversion"/>			
				</td>
			</tr>
		</table>
	</xsl:template>
	
	<xsl:template match="item" mode="otherversion">
		<a href="{@href}">
			<xsl:value-of select="."/>
		</a>
		<xsl:choose>
			<xsl:when test="last()"/> 
			<xsl:otherwise> &#149; </xsl:otherwise> 
		</xsl:choose>

	</xsl:template>
	
	<xsl:template match="dir-module" mode="search">
	</xsl:template>
	
	<xsl:template match="dir-module" mode="contents">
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
					<xsl:attribute name="src">
						<xsl:value-of select="$texts/text[@id = $text_id]/@img"/>
					</xsl:attribute>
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
						<xsl:copy-of select="$texts/text[@id = $text_id]/* | $texts/text[@id = $text_id]/text()"/>								</xsl:otherwise>
				</xsl:choose>
			</xsl:otherwise>
		</xsl:choose>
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
				<span class="date"><xsl:value-of select="concat($start-day,$sep,$end-day,' ',$end-month-show,' ',$end-year)"/></span>
			</xsl:when>
			<xsl:when test="$start-year = $end-year and $start-month != $end-month">
				<span class="date"><xsl:value-of select="concat($start-day,' ',$start-month-show,$sep,$end-day,' ',$end-month-show,' ',$end-year)"/></span>
			</xsl:when>
			<xsl:otherwise>
				<span class="date"><xsl:value-of select="concat($start-day,' ',$start-month-show,' ',$start-year,$sep,$end-day,' ',$end-month-show,' ',$end-year)"/></span>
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
				
	<xsl:template match="event" mode="place">
		(
		<xsl:if test="string-length(city)>= 1">
			<xsl:apply-templates select="city"/>,
		</xsl:if>
		<xsl:apply-templates select="country"/>)
	</xsl:template>	

	<xsl:template match="event" mode="more">
		<a href="{$transformation}?xml[]={$wxis}/?IsisScript={$IsisScript-path}{$dir-location}/search.xis|card={card-id}|lang={$lang}&amp;xml[]=GET&amp;xsl=xsl/direve-show.xsl&amp;lang={$lang}">
			<xsl:call-template name="textinclude">
				<xsl:with-param name="text_id" select="'more info'"/>
			</xsl:call-template>
		</a>
	</xsl:template>
	
	<xsl:template name="navigation">
		<xsl:param name="level"/>

		<table width="760" border="0" cellspacing="0" cellpadding="3" align="center">
			<tr>
				<td class="navigation">
					<a href="{$transformation}?xml[]={$wxis}/?IsisScript={$IsisScript-path}{$dir-location}/main.xis|lang={$lang}&amp;xml[]=GET&amp;xsl={$main-xsl}&amp;lang={$lang}" class="navigation">
						<xsl:call-template name="textinclude">
							<xsl:with-param name="text_id" select="'title'"/>
						</xsl:call-template>
					</a>
					&#160;&gt;&#160;
					<xsl:call-template name="textinclude">
						<xsl:with-param name="text_id" select="$level"/>
					</xsl:call-template>
				</td>
			</tr>
		</table>
		<br/>	
	</xsl:template>
	
	<xsl:template name="title">
		<xsl:param name="title"/>
		<xsl:param name="line_width"/>
	
		<p>
			<xsl:call-template name="textinclude">
				<xsl:with-param name="text_id" select="$title"/>
				<xsl:with-param name="class" select="'title'"/>
			</xsl:call-template>
			<br/>
			<xsl:call-template name="textinclude">
				<xsl:with-param name="text_id" select="'line'"/>
				<xsl:with-param name="width" select="$line_width"/>
				<xsl:with-param name="height" select="'1'"/>
			</xsl:call-template>
		</p>
	</xsl:template>
	<!--Adicionado por Domingos em 01/02/2008 pedido Rodrigo -->
	<xsl:template name="eventSuggestion">
	    <xsl:param name="language"/>
	    <xsl:choose>
        <xsl:when test="$language = 'pt' ">
                <span class="indique"><a href="#" onclick="MM_openBrWindow('/direve/plugin_indique/pt/insert_events.php?lang=pt','Dir_Ev','width=454,height=343')">Indicação de Evento</a></span>
        </xsl:when>
        <xsl:when test="$language = 'en' ">
                <span class="indique"><a href="#" onclick="MM_openBrWindow('/direve/plugin_indique/en/insert_events.php?lang=en','Dir_Ev','width=454,height=343')">Submit an Event</a></span>
        </xsl:when>
        <xsl:when test="$language = 'es' ">
                <span class="indique"><a href="#" onclick="MM_openBrWindow('/direve/plugin_indique/es/insert_events.php?lang=es','Dir_Ev','width=454,height=343')">Sugerencia de Evento</a></span>
        </xsl:when>
    </xsl:choose>
	</xsl:template>
</xsl:stylesheet>