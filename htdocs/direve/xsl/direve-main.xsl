<?xml version="1.0" encoding="iso-8859-1"?>

<xsl:stylesheet	xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:output method="html" encoding="iso-8859-1"/>
    <xsl:include href="direve-global.xsl"/>

    <xsl:variable name="curr-date" select="substring(/root/dir-module/dir-event/@date,1,6)"/>

    <xsl:template match="dir-module" mode="search">
        <br/>
        <xsl:apply-templates select="." mode="form"/>
    </xsl:template>
	
    <xsl:template match="dir-module" mode="contents">
        <table width="760" border="0" cellspacing="0" cellpadding="0" align="center">
            <tr>
                <td width="600" valign="top">
                    <xsl:apply-templates select="dir-event/next-list"/>
                    <br/>
                </td>
                <td width="250" valign="top">
                    <xsl:apply-templates select="." mode="date-search"/>
                    <br/>
                </td>
            </tr>
        </table>
        <br/>
    </xsl:template>

    <xsl:template match="dir-module" mode="form">
        <form action="{$transformation}" method="GET" onFocus="this.blur();" accept-charset="ISO-8859-1">
            <input type="hidden" name="xml[]" value="{$wxis}/?IsisScript={$search-xis}"/>
            <input type="hidden" name="xmlForm[]" value="yes"/>
            <input type="hidden" name="xml[]" value="GET"/>
            <input type="hidden" name="xsl" value="{$browse-xsl}"/>
            <input type="hidden" name="lang" value="{$lang}"/>
			
            <table width="760" border="0" cellspacing="0" cellpadding="2" align="center" class="search">
                <tr>
                    <td width="760">
                        <xsl:apply-templates select="." mode="free-search"/>
                    </td>
                </tr>
            </table>
        </form>
    </xsl:template>

    <xsl:template match="dir-module" mode="free-search">
        <table width="100%" border="0" cellspacing="0" cellpadding="2">
            <tr>
                <td width="3%">
                </td>
                <td width="97%" colspan="2">
                    <xsl:call-template name="textinclude">
                        <xsl:with-param name="text_id" select="'free search'"/>
                        <xsl:with-param name="class" select="'searchTitle'"/>
                    </xsl:call-template>
                </td>
            </tr>
            <tr>
                <td width="3%">
                </td>
                <td width="50%">
                    <input type="text" name="words" size="50"/>&#160;
                    <select name="select1">
                        <option value="">
                            <xsl:call-template name="textinclude">
                                <xsl:with-param name="text_id" select="'year/month'"/>
                            </xsl:call-template>
                        </option>
                        <xsl:apply-templates select="dir-event/date-list/item" mode="select"/>
                    </select>
                </td>
                <td width="20%" align="center">
                    <xsl:choose>
                        <xsl:when test="string-length($texts/text[@id = 'search buttom']/@img) >= 1">
                            <input type="image" name="submit" src="{$texts/text[@id = 'search buttom']/@img}" class="input_submit" border="0" />
                        </xsl:when>
                        <xsl:otherwise>
                            <input type="submit" name="submit" value="{$texts/text[@id = 'search buttom']}" class="input_submit"/>
                        </xsl:otherwise>
                    </xsl:choose>
                    <br/>
                </td>
                <td width="27%">
                </td>
            </tr>
            <tr>
                <td width="3%">
                </td>
                <td width="50%">
                    <input type="radio" name="connector" value="AND" checked="checked" />
                    <xsl:call-template name="textinclude">
                        <xsl:with-param name="text_id" select="'all words'"/>
                    </xsl:call-template>
                    <input type="radio" name="connector" value="OR" />
                    <xsl:call-template name="textinclude">
                        <xsl:with-param name="text_id" select="'any word'"/>
                    </xsl:call-template>
                </td>
                <td width="27%">
                </td>
            </tr>
        </table>
    </xsl:template>

    <xsl:template match="date-list/item" mode="select">
        <option value="{cod}^n{name}">
            <xsl:apply-templates select="name"/>
        </option>
    </xsl:template>

    <xsl:template match="dir-module" mode="date-search">
        <table width="100%" border="0" cellspacing="0" cellpadding="4" class="box">
            <tr>
                <td width="100%" class="box_title">
                    <img border="0" title="Indique seu Evento" src="/direve/image/icone_indique.gif"/>
                    <xsl:call-template name="eventSuggestion">
                        <xsl:with-param name="language" select="$lang"/>
                    </xsl:call-template>
                </td>
            </tr>
        </table>
        <br/>
        <table width="100%" border="0" cellspacing="0" cellpadding="4" class="box">
            <tr>
                <td width="100%" class="box_title">
                    <xsl:call-template name="textinclude">
                        <xsl:with-param name="text_id" select="'next events by date'"/>
                    </xsl:call-template>
                </td>
            </tr>
            <tr>
                <td width="100%" class="box_content">
                    <b>
                        <xsl:value-of select="substring($curr-date,1,4)"/>
                    </b>
                    <br/>
                    <xsl:apply-templates select="dir-event/date-list/item"/>
                </td>
            </tr>
        </table>
        <br/>
		
        <table width="100%" border="0" cellspacing="0" cellpadding="4" class="box">
            <tr>
                <td width="100%" class="box_title">
                    <xsl:call-template name="textinclude">
                        <xsl:with-param name="text_id" select="'previous events'"/>
                    </xsl:call-template>
                </td>
            </tr>
            <tr>
                <td width="100%" class="box_content">
                    <xsl:apply-templates select="dir-event/date-list/item" mode="previous"/>
                </td>
            </tr>
        </table>
        <br/>
        <table width="100%" border="0" cellspacing="0" cellpadding="4" class="box">
            <tr>
                <td width="100%" class="box_title">
                    <div style="margin: 5px 5px 5px 5px">
                        <a href="rss">
                            <img src="image/ico_rss.gif"/> RSS
                        </a>
                    </div>
                </td>
            </tr>
        </table>
    </xsl:template>

    <xsl:template match="date-list/item">
        <!-->Correção do bug que adiciona 00 no final da pesquisa por ano redondo<-->
        <xsl:variable name="start-date" select="substring(cod,6,6)"/>
        <xsl:if test="$start-date &gt;= $curr-date">
            <xsl:variable name="onlyMonths" select="substring(cod,10,2)"/>
            <xsl:choose>
                <xsl:when test="normalize-space($onlyMonths) &lt; 1">
                    <xsl:variable name="onlyYear" select="substring(cod,6,4)"/>
                    <a href="{$transformation}?xml[]={$wxis}/?IsisScript={$search-xis}&amp;xmlForm[]=yes&amp;xml[]=GET&amp;xsl={$browse-xsl}&amp;lang={$lang}&amp;select1=DATE={$onlyYear}$^n{name}">
                        <xsl:apply-templates select="name"/>
                    </a>
                </xsl:when>
                <xsl:otherwise>
                    <a href="{$transformation}?xml[]={$wxis}/?IsisScript={$search-xis}&amp;xmlForm[]=yes&amp;xml[]=GET&amp;xsl={$browse-xsl}&amp;lang={$lang}&amp;select1={cod}^n{name}">
                        <xsl:apply-templates select="name"/>
                    </a>
                </xsl:otherwise>
            </xsl:choose>
            <br/>
        </xsl:if>
    </xsl:template>

    <xsl:template match="date-list/item" mode="previous">
        <xsl:variable name="start-date" select="substring(cod,6,6)"/>
        <xsl:if test="$start-date &lt; $curr-date">
            <xsl:variable name="onlyMonths" select="substring(cod,10,2)"/>
            <xsl:choose>
                <xsl:when test="normalize-space($onlyMonths) &lt; 1">
                    <xsl:variable name="onlyYear" select="substring(cod,6,4)"/>
                    <a href="{$transformation}?xml[]={$wxis}/?IsisScript={$search-xis}&amp;xmlForm[]=yes&amp;xml[]=GET&amp;xsl={$browse-xsl}&amp;lang={$lang}&amp;select1=DATE={$onlyYear}$^n{name}">
                        <xsl:apply-templates select="name"/>
                    </a>
                </xsl:when>
                <xsl:otherwise>
                    <a href="{$transformation}?xml[]={$wxis}/?IsisScript={$search-xis}&amp;xmlForm[]=yes&amp;xml[]=GET&amp;xsl={$browse-xsl}&amp;lang={$lang}&amp;select1={cod}^n{name}">
                        <xsl:apply-templates select="name"/>
                    </a>
                </xsl:otherwise>
            </xsl:choose>
            <br/>
        </xsl:if>
    </xsl:template>

    <xsl:template match="date-list/item/name">
        <xsl:choose>
            <xsl:when test="contains( . ,' ')">
                <xsl:value-of select="concat('&#160;&#160;',substring-before( . ,' '))"/>
            </xsl:when>
            <xsl:otherwise>
                <br/>
                <b>
                    <xsl:value-of select="."/>
                </b>
            </xsl:otherwise>
        </xsl:choose>
        <xsl:value-of select="concat(' (', ../value ,')')"/>
    </xsl:template>

    <xsl:template match="next-list">
        <xsl:call-template name="title">
            <xsl:with-param name="title" select="'next events'"/>
            <xsl:with-param name="line_width" select="'500'"/>
        </xsl:call-template>

        <table cellspacing="0" cellpadding="2" border="0">
            <xsl:apply-templates select="event"/>
        </table>
    </xsl:template>

    <xsl:template match="event">
        <tr valign="top">
            <td>
                <xsl:call-template name="textinclude">
                    <xsl:with-param name="text_id" select="'pointer'"/>
                </xsl:call-template>
            </td>
            <td>
                <xsl:apply-templates select="start-date"/>
                <br/>
                <xsl:apply-templates select="name"/>
                <br/>
                <xsl:apply-templates select="." mode="place"/>
                <br/>
                <xsl:apply-templates select="." mode="more"/>
                <br/>
                <br/>
            </td>
        </tr>
    </xsl:template>
</xsl:stylesheet>

