<?xml version="1.0" encoding="iso-8859-1" ?> 
<xsl:stylesheet version="1.0"  xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="html" encoding="iso-8859-1"/>
 <!-- 
File Name:update.xsl
Created Date:30/04/2002
Updated Date:30/04/2002
Version:1.0
Created By Christian T
Updated by:Christian T
Description:
xsl que interage com um xml,... 
  -->
<xsl:include href="home.xsl" />
<xsl:template match="http-info" mode="body-middle-left">
	<xsl:apply-templates select="$CONTROL-CONTENT//functions/item[@type='update']" mode="body-middle-left" >
		<xsl:with-param name="record" select="//record"/>
	</xsl:apply-templates>
	<xsl:apply-templates select="$CONTROL-CONTENT//functions/item[@type='message']" mode="body-middle-left" />
</xsl:template>

<xsl:template match="http-info" mode="body-middle-right"/>
</xsl:stylesheet>
