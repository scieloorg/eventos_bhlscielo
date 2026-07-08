<?xml version="1.0" encoding="iso-8859-1" ?> 
<xsl:stylesheet version="1.0"  xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="html" encoding="iso-8859-1"/>
<!-- 
File Name:operations.xsl
By Roberta M Takenaka
Last update: 28.05.2002

Description:
	Gera a página das funções: activate, deactivate, backup, invert, unlock, publish e seus respectivas páginas de retorno.
-->
<xsl:include href="home.xsl" />

<xsl:template match="http-info" mode="body-middle-left">
<table cellpadding="5" cellspacing="5">
	<xsl:choose>
		<xsl:when test="not(//result)">
			<tr>
				<td>
					<xsl:apply-templates select="$function/item"  mode="css"/>
				</td>
			</tr>
			<!--xsl:apply-templates select="$CONTROL-CONTENT//messages/message[@function=$op]/item[@class='info']" mode="body-middle-left" /-->
			<tr>
			        <xsl:apply-templates select="$CONTROL-CONTENT//functions/item[@type=$op]" mode="submit"/>
		        </tr>
		</xsl:when>
		<xsl:when test="//result">
			<tr>
				<td>
					<xsl:apply-templates select="$function/item[@type='data-process']"  mode="css"/>
				</td>
			</tr>
			<xsl:apply-templates select="//message">
				<xsl:with-param name="message-set" select="$CONTROL-CONTENT//message[@function=$op]"/>
			</xsl:apply-templates>
            <xsl:apply-templates select="$CONTROL-CONTENT//functions/item[@type='home']" mode="submit"/>
		</xsl:when>
	</xsl:choose>
</table>
</xsl:template>

<xsl:template match="result/message">
	<xsl:param name="message-set"/>
	<xsl:apply-templates select="item">
		<xsl:with-param name="message-set" select="$message-set"/>
	</xsl:apply-templates>
</xsl:template>

<xsl:template match="result/message/item"/>

<xsl:template match="item[@type='return']">
	<xsl:param name="message-set"/>
	<xsl:variable name="id" select="."/>

	<!--xsl:comment><xsl:copy-of select="$message-set/item[@id=$id]"/></xsl:comment-->
	<xsl:comment><xsl:value-of select="$id"/></xsl:comment>
	<xsl:comment><xsl:value-of select="$op"/></xsl:comment>

	<xsl:apply-templates  select="$message-set/item[@id=$id]"/>
</xsl:template>

<xsl:template match="message/item[@type='message']" >
        <tr>
                <td class="{@class}">
                        <xsl:value-of select="."/>
                </td>
        </tr>
</xsl:template>


<xsl:template match="http-info" mode="body-middle-right"/>

</xsl:stylesheet>
