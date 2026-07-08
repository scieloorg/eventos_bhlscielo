<?xml version="1.0" encoding="iso-8859-1" ?> 
<xsl:stylesheet version="1.0"  xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="html" encoding="iso-8859-1"/>
 <!-- 
File Name:delete.xsl
Created Date:30/04/2002
Updated Date:30/04/2002
Version:1.0
Created By Christian T
Updated by:Christian T
Description:
xml: dir_adm.xml e edit.xis | COm estas 2 xml esta xsl chama a common.xsl para mostrar o registro e deletarlo.
-->
<xsl:include href="home.xsl" />
<xsl:template match="http-info" mode="body-middle-left">
	<xsl:apply-templates select="$CONTROL-CONTENT//functions/item[@type='delete']" mode="body-middle-left" >
		<xsl:with-param name="record" select="//record"/>
	</xsl:apply-templates>
</xsl:template>

<xsl:template match="http-info" mode="body-middle-right"/>
</xsl:stylesheet>
