<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="html" encoding="iso-8859-1"/>
<!--
File Name:HOME.XSL
Created Date:26/04/2002
Updated Date:29/04/2002
Version:1.0
Created By Christian T
Updated by:Christian T
Description:
xsl de execuçao do site, este tem a pagina rpinciparl contempla a dir_adm.xml e de resultado que é a IYP(IsisScript) com criterio $
de busca,esta dividida em : body top,body-bottom, body-middle,  body-middle right e  left. Iclui as funcões variables e commoneowe-->
	<xsl:include href="variables.xsl"/>
	<xsl:include href="common.xsl"/>
    
	<xsl:template match="/">
		<xsl:apply-templates select="//http-info" mode="html"/>
	</xsl:template>
	<xsl:template match="http-info" mode="html">
		<html>
			<xsl:apply-templates select="." mode="head"/>
			<xsl:apply-templates select="." mode="body"/>
		</html>
	</xsl:template>
	<xsl:template match="http-info" mode="head">
		<head>
            <xsl:apply-templates select="." mode="title"/>
			<xsl:apply-templates select="." mode="link"/>
			<xsl:apply-templates select="." mode="script"/>
		</head>
	</xsl:template>
	<xsl:template match="http-info" mode="title">
		<title>
			<xsl:apply-templates select="$CONTROL-CONTENT//site-info/item[@type = 'title']" mode="text"/>
		</title>
	</xsl:template>
	<xsl:template match="http-info" mode="link">
		<link rel="stylesheet">
			<xsl:attribute name="href"><xsl:apply-templates select="$CONTROL-CONTENT//site-info/item[@type = 'css']" mode="text"/></xsl:attribute>
		</link>
	</xsl:template>
	<xsl:template match="http-info" mode="script">
		<script language="JavaScript">
			<xsl:attribute name="src"><xsl:apply-templates select="$CONTROL-CONTENT//site-info/item[@type = 'js']" mode="text"/></xsl:attribute>
		</script>
	</xsl:template>
	<xsl:template match="http-info" mode="body">
		<body>
			<table align="center" width="720" border="0">
				<xsl:apply-templates select="." mode="body-top"/>
				<xsl:apply-templates select="." mode="body-middle"/>
				<xsl:apply-templates select="." mode="body-bottom"/>
			</table>
		</body>
	</xsl:template>
	
	<xsl:template match="http-info" mode="body-top">
		<tr>
			<td width="100%" colspan="2" class="background">
				<span class="siteTitle">
					<xsl:apply-templates select="$CONTROL-CONTENT//site-info/item[@type = 'header']" mode="css"/>
				</span>
			</td>
		</tr>
		<tr>
			<td width="100%" colspan="2">
				<table width="100%" cellpadding="2">
					<tr>
						<td align="left" width="70%" class="user">
							<!-- colocar o tipo de usuário: Documentalista | Editor | Administrador -->
							<xsl:apply-templates select="$CONTROL-CONTENT//user-type/item[@id=$user]" mode="text"/>
						</td>
						<xsl:if test="$op!='home' or $op=''">
							<td align="right" width="25%" class="buttom">
								<xsl:apply-templates select="$CONTROL-CONTENT//links/item[@id='home']" mode="link">
									<xsl:with-param name="moreParams">&amp;mfn=<xsl:value-of select="//@mfn"/></xsl:with-param> 
								</xsl:apply-templates>
							</td>
						</xsl:if>
						<td align="right" width="*" class="buttom">
							<a>
								<xsl:attribute name="href"><xsl:apply-templates select="$CONTROL-CONTENT//actions/item[@type = 'exit']" mode="link"/></xsl:attribute>
								<xsl:attribute name="class"></xsl:attribute>
								<xsl:apply-templates select="$CONTROL-CONTENT//actions/item[@type = 'exit']" mode="text"/>
							</a>
						</td>
					</tr>
				</table>
			</td>
		</tr>
		<tr align="center">
			<td height="10" colspan="2">&#160;</td>
		</tr>
	</xsl:template>
	<xsl:template match="http-info" mode="body-middle">
		<tr align="center" valign="top">
			<td>
				<xsl:apply-templates select="." mode="body-middle-left"/>
			</td>
			<td valign="top">
				<xsl:apply-templates select="." mode="body-middle-right"/>
			</td>
		</tr>
		<xsl:apply-templates select="$CONTROL-CONTENT//result-list/tab-header" mode="list"/>
	</xsl:template>

	<xsl:template match="http-info" mode="body-middle-left">
		<table border="{$border}">
			<tr align="center">
				<xsl:apply-templates select="$CONTROL-CONTENT//search"/>
			</tr>
			<tr align="center">
				<td height="10">&#160;</td>
			</tr>
			<tr>
				<td>
					<xsl:apply-templates select="$CONTROL-CONTENT//result-list/item[@type='header']"/>
				</td>
			</tr>
			<xsl:apply-templates select="$CONTROL-CONTENT//status-list/item[@type='isis']" mode="body-middle"/>
		</table>
	</xsl:template>

	<xsl:template match="search">
		<form name="search_form" accept-charset="ISO-8859-1">
			<xsl:attribute name="action">
				<xsl:apply-templates select="@action"/>
			</xsl:attribute>
			<xsl:attribute name="method">
				<xsl:apply-templates select="@method"/>
			</xsl:attribute>
			<xsl:attribute name="onSubmit">
				<xsl:apply-templates select="@onSubmit"/>
			</xsl:attribute>
			<td class="label" valign="middle">
				<xsl:apply-templates select="@label"/>&#160;
				<xsl:apply-templates select="item" mode="search"/>
			</td>
			<xsl:apply-templates select="$CGI/*[name()='lang' or name()='user_type' or name()='function' or name()='login']" mode="form"/>
		</form>
	</xsl:template>
	<xsl:template match="item[@type='header']" >
		<tr>
			<td class="header" >	
				<xsl:value-of select="."/>
			</td>
		</tr>
		<tr>
			<td height="20">&#160;</td>
		</tr>
	</xsl:template>


	<xsl:template match="result-list/item[@type = 'header']">
		<table width="100%" cellpadding="2" cellspacing="0" border="{$border}">
			<tr>
				<td width="100%">
					<xsl:apply-templates select="." mode="css"/>
				</td>
			</tr>
			<tr align="center">
				<td height="10">&#160;</td>
			</tr>
			<tr align="center" valign="top">
				<td>
				<script language="Javascript" src="/direve/js/links.js"></script>
				<form name="formHref" action="/direve/xmlRoot.php" method="post">
						<input type="hidden" name="" value=""/>
						<input type="hidden" name="" value=""/>
						<input type="hidden" name="" value=""/>
						<input type="hidden" name="" value=""/>
						<input type="hidden" name="" value=""/>
						<input type="hidden" name="" value=""/>
						<input type="hidden" name="" value=""/>
						<input type="hidden" name="" value=""/>
						<input type="hidden" name="" value=""/>
						<input type="hidden" name="" value=""/>
						<input type="hidden" name="" value=""/>
						<input type="hidden" name="" value=""/>
						<input type="hidden" name="" value=""/>
					<table width="100%" align="left" cellpadding="0" cellspacing="2" border="{$border}">
						<xsl:apply-templates select="item" mode="result"/>
					</table>
				</form>
				</td>
			</tr>
		</table>
	</xsl:template>
	
	<xsl:template match="item" mode="list-header">
		<td class="{@css}">
			<xsl:value-of select="@value"/>
		</td>
	</xsl:template>
	
	<xsl:template match="item[@id='isis-status']" mode="list-header">
		<xsl:if test="//user-type/item[@id=$user]/function-list/item[@rid='unlock']">
			<td class="{@css}">
				<xsl:value-of select="@value"/>
			</td>
		</xsl:if>
	</xsl:template>

	
	<xsl:template match="result-list/tab-header" mode="list">
		<xsl:if test="$IYP-RESULT/browse">
			<tr align="center">
				<td colspan="2">
					<hr width="400"/>
				</td>
			</tr>
			<tr align="center">
				<td colspan="2">
					<table width="100%" cellpadding="3" cellspacing="1" bgcolor="#F5F5F5">
					<tr>				
							<xsl:apply-templates select="item" mode="list-header"/>
					</tr>
						<xsl:apply-templates select="$IYP-RESULT/browse"/>
					</table>
				</td>
			</tr>
		</xsl:if>
	</xsl:template>
	<xsl:template match="browse">

		<tr class="record" onmouseover="this.style.backgroundColor='#F5F5F5'" onmouseout="this.style.backgroundColor='#FFFFFF'">
			<xsl:attribute name="bgcolor"><!--xsl:if test="position() mod 2= 0"-->white<!--/xsl:if--></xsl:attribute>
			<td width="5%" height="20" valign="top">
				<xsl:apply-templates select="isis-current"/>
			</td>
			<td width="16%" valign="top">
				<xsl:apply-templates select="start-date"/>
			</td>
			<td width="50%" valign="top">
				<xsl:apply-templates select="name/occ" mode="external-link">	
					<xsl:with-param name="url" select="url/occ"/>
				</xsl:apply-templates>
			</td>
			<td width="15%" valign="top">
				<xsl:apply-templates select="status"/>
			</td>
			<xsl:apply-templates select="isis-status"/>
			<xsl:apply-templates select="$CONTROL-CONTENT//links/item" mode="menu-horizontal">
				<xsl:with-param name="moreParams"><xsl:value-of select="id/occ"/>|login=<xsl:value-of select="//cgi/login"/></xsl:with-param>
			</xsl:apply-templates>
		</tr>
	</xsl:template>
	

	<xsl:template match="status">
		<xsl:variable name="myId" select="occ"/>
		<xsl:apply-templates select="$CONTROL-CONTENT//status-list/item[@type='record']/item[@id = $myId]" mode="output"/>
	</xsl:template>
	<xsl:template match="start-date|field[@name='start-date']|field[@name='end-date']">
		<xsl:value-of select="substring(occ,1,4)"/>-<xsl:value-of select="substring(occ,5,2)"/>-<xsl:value-of select="substring(occ,7,2)"/>
	</xsl:template>
	<xsl:template match="isis-current">
		<xsl:apply-templates select="occ"/>/<xsl:apply-templates select="../isis-total/occ"/>
	</xsl:template>
	<xsl:template match="prolog">
		<xsl:apply-templates select="newexpr"/>
		<xsl:apply-templates select="Isis_Total"/>
		<xsl:if test="Isis_Total/occ!=0">
			<xsl:apply-templates select="showing-from"/>
			<xsl:apply-templates select="page-navigation"/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="newexpr |  Isis_Total">
		<tr>
			<td class="value">
				<xsl:apply-templates select="occ"/>
			</td>
		</tr>
	</xsl:template>
	<xsl:template match="showing-from">
		<tr>
			<td class="value">
				<xsl:apply-templates select="occ"/> ... <xsl:apply-templates select="../showing-to/occ"/>
			</td>
		</tr>
	</xsl:template>
	<xsl:template match="page-navigation">
		<tr>
			<td class="value">
				<xsl:apply-templates select="occ[@nav-status = 'C']/@nav-page"/>/<xsl:apply-templates select="occ[position() = last()]/@nav-page"/>
			</td>
		</tr>
		<tr>
			<td class="value">
				<xsl:apply-templates select="occ" mode="all-pages"/>
			</td>
		</tr>
	</xsl:template>
	<xsl:template match="newexpr |  Isis_Total">
			<td class="value">
				<xsl:apply-templates select="occ"/>
			</td>
	</xsl:template>
	<xsl:template match="showing-from">
			<td class="value">
				<xsl:apply-templates select="occ"/> ... <xsl:apply-templates select="../showing-to/occ"/>
			</td>
	</xsl:template>
	<xsl:template match="page-navigation" mode="current">
	 <!-- Alterado por Domingos Teruel [SCI] 12/11/2004-->
	        <!-- Variavel que contem o total de registros encontratos utilizado para calcular o numero de paginas-->
	        <xsl:variable name="totalRec"><xsl:value-of select="../Isis_Total"/></xsl:variable>
			<td class="value" nowrap="nowrap">
				<xsl:apply-templates select="occ[@nav-status = 'C']/@nav-page"/>/
				<!-- Esta linha é a que calcula o numero total de paginas -->
				<xsl:value-of select="ceiling($totalRec div 10)"/><!-- LINE OLD xsl:apply-templates select="occ[position() = last()]/@nav-page"/-->
			</td>
	</xsl:template>
	<xsl:template match="page-navigation">
			<td class="value">
			    <!-- Alterado por Domingos Teruel [SCI] 12/11/2004-->
		        <!-- Acrescentado esta funcao que voltar para o próximo conjunto de paginas -->			  		
		  <xsl:apply-templates select="occ[last()]/@nav-page" mode="call-page-previous">		
	               <xsl:with-param name="lastPage"><xsl:value-of select="occ/@nav-page"/></xsl:with-param>
	               <xsl:with-param name="image"></xsl:with-param>		
	      </xsl:apply-templates>
	      
				<xsl:apply-templates select="occ" mode="all-pages"/>
			</td>
	</xsl:template>
	<xsl:template match="page">
		<xsl:apply-templates select="../page-navigation" mode="current"/>		
	</xsl:template>
	<xsl:template match="occ" mode="all-pages">		
		<xsl:choose>
			<xsl:when test="@nav-status = 'C'">
				<xsl:apply-templates select="@nav-page"/>&#160;
			</xsl:when>
			<xsl:otherwise>
				<xsl:apply-templates select="." mode="visible-pages"/>				
			</xsl:otherwise>
		</xsl:choose>
		<!-- Alterado por Domingos Teruel [SCI] 12/11/2004-->
		<!-- Acrescentado esta funcao para ir para o próximo conjunto de paginas -->
		<xsl:if test ="position()=last()">	
		  <xsl:apply-templates select="./@nav-page" mode="call-page-next">		
	               <xsl:with-param name="lastPage"><xsl:value-of select="@nav-page"/></xsl:with-param>
	               <xsl:with-param name="image"></xsl:with-param>		
	      </xsl:apply-templates>
	    </xsl:if>
	</xsl:template>
	<xsl:template match="occ" mode="visible-pages">
		<a>
			<xsl:apply-templates select="." mode="url"/>
			<xsl:apply-templates select="@nav-page"/>
		</a>&#160;
	</xsl:template>
	<!-- Adicionado por Domingos em 12/11/2004 1601 -->
	<xsl:template match="@nav-page" mode="call-page-next">		
        <xsl:param name="lastPage"/>		
	    <xsl:variable name="request-uri-before" select="substring-before($XML_URI,'page=')"/>
	    <xsl:variable name="request-uri-after" select="substring-after(substring-after($XML_URI,'page='),'&amp;')"/>
        <xsl:variable name="totalRec"><xsl:value-of select="../../../Isis_Total"/></xsl:variable>
	    <xsl:variable name="totalPage"><xsl:value-of select="ceiling($totalRec div 10)"/></xsl:variable>
	    
	    <xsl:if test="$lastPage &lt; $totalPage">
	       <a>
	       <xsl:attribute name="href">
		          <xsl:value-of select="concat($SCRIPT_NAME,'?xml=', $request-uri-before, 'page=', ($lastPage + 1), '|expr=', $EXPR_STRING, '&amp;', $request-uri-after, '&amp;xsl=', $XSL_URI, '&amp;lang=', $LANG, '&amp;expr=', $EXPR_STRING,'&amp;user_type=',$user, '&amp;login=', $login)"/>
	       </xsl:attribute>
	       <strong> &gt;&gt; </strong>
	       </a>				
	    </xsl:if>
	</xsl:template>
	<!-- Adicionado por Domingos em 12/11/2004 1601 -->
	<xsl:template match="occ/@nav-page" mode="call-page-previous">		
        <xsl:param name="lastPage"/>	        	
	    <xsl:variable name="request-uri-before" select="substring-before($XML_URI,'page=')"/>
	    <xsl:variable name="request-uri-after" select="substring-after(substring-after($XML_URI,'page='),'&amp;')"/>
        <xsl:if test="($lastPage - 1) != 0">
	       <a>
	       <xsl:attribute name="href">
		          <xsl:value-of select="concat($SCRIPT_NAME,'?xml=', $request-uri-before, 'page=', ($lastPage - 1), '|expr=', $EXPR_STRING, '&amp;', $request-uri-after, '&amp;xsl=', $XSL_URI, '&amp;lang=', $LANG, '&amp;expr=', $EXPR_STRING,'&amp;user_type=',$user, '&amp;login=', $login)"/>
	       </xsl:attribute>
	       <strong> &lt;&lt; </strong>
	       </a>				
	     </xsl:if>
	</xsl:template>


	<xsl:template match="http-info" mode="body-middle-right">
		<xsl:if test="$user!='ed'">
		<table border="{$border}" cellpadding="3" class="functionBar">

			<tr valign="top">
				<td>
					<xsl:apply-templates select="$CONTROL-CONTENT//functions" mode="css"/> 
				</td>
			</tr>
			<tr valign="top">
				<td>
				<xsl:apply-templates select="$CONTROL-CONTENT//links" mode="menu"/>
				</td>
			</tr>
		</table>
		</xsl:if>
	</xsl:template>


	<xsl:template match="item" mode="insert">
		<xsl:apply-templates select="item/@value"/>
	</xsl:template>

	<xsl:template match="http-info" mode="body-bottom"/>

	<xsl:template match="@label" mode="header">
		<tr>
			<td>
				<h2 class="header">
					<center><xsl:apply-templates select="."/></center>
				</h2>
			</td>
		</tr>
	</xsl:template>
	
	<xsl:template match="item" mode="text">
		<xsl:apply-templates select="@label"/>
		<xsl:apply-templates select="text()"/>
	</xsl:template>
	<xsl:template match="item" mode="link">
		<xsl:apply-templates select="@href"/>
	</xsl:template>
	<xsl:template match="item" mode="search">
			<input type="{@type}" name="{@name}" size="{@size}" value="{@value}"></input>&#160;
	</xsl:template>

	<xsl:template match="item" mode="result">
		<xsl:variable name="id" select="@id"/>
		<xsl:variable name="item" select="$IYP-RESULT/prolog/node()[name()=$id]"/>
		<xsl:if test="count($item/occ)">
		<tr>
			<td width="50%">
				<xsl:apply-templates select="." mode="css"/>
			</td>
			<td>
				<xsl:apply-templates select="$item"/>
			</td>
		</tr>
		</xsl:if>
	</xsl:template>

	<xsl:template match="status-list/item[@type='isis']" mode="body-middle">
		<xsl:if test="//user-type/item[@id=$user]/function-list/item[@rid='unlock']">
			<tr align="center">
				<td colspan="2">
				</td>
			</tr>
			<tr>
				<td align="center">
					<table width="100%">
						<xsl:apply-templates select="item" mode="body-middle"/>
					</table>
				</td>
			</tr>
		</xsl:if>
	</xsl:template>

	<xsl:template match="status-list/item[@type='isis']/item" mode="body-middle">
		<xsl:variable name="id" select="@name"/>
		<xsl:variable name="attach" select="document($CONTROL-CONTENT//attach[@id='status-db']/@file)//item[@type=$id]"/>

		<tr class="info">
			<td width="50%" align="right" class="label"><xsl:value-of select="@label"/></td>
			<td align="left" >
				<xsl:apply-templates select="$attach"/>
			</td>
		</tr>
	</xsl:template>


</xsl:stylesheet>
