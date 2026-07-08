<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:fo="http://www.w3.org/1999/XSL/Format">
<!-- 
File Name:common.xsl
Created Date:26/04/2002
Updated Date:26/04/2002
Version:1.0
Created By Christian T
Updated by:Christian T
Description: funcao que parte a  request uri para inserir no meio da url a pagina�ao atual com o link direcionando ela  a respctiva pagina

-->
<xsl:template match="occ" mode="url">
	<!--
	<xsl:variable name="request-uri-before" select="substring-before($REQUEST_URI,'page=')"/>
	<xsl:variable name="request-uri-after" select="substring-after(substring-after($REQUEST_URI,'page='),'&amp;')"/>
	-->
	<xsl:variable name="request-uri-before" select="substring-before($XML_URI,'page=')"/>
	<xsl:variable name="request-uri-after" select="substring-after(substring-after($XML_URI,'page='),'&amp;')"/>
	

	<xsl:attribute name="href">#</xsl:attribute>
	<!--xsl:attribute name="href">
		<xsl:value-of select="concat($SCRIPT_NAME,'?xml=', $request-uri-before, 'page=', @nav-page, '|expr=', $EXPR_STRING, '&amp;', $request-uri-after, '&amp;xsl=', $XSL_URI, '&amp;lang=', $LANG, '&amp;expr=', $EXPR_STRING,'&amp;user_type=',$user, '&amp;login=', $login)"/>
	</xsl:attribute-->

	<xsl:attribute name="onclick">
		<!--document.location='<xsl:value-of select="concat($SCRIPT_NAME,'?xml=', $request-uri-before, 'page=', @nav-page, '|expr=', $EXPR_STRING, '&amp;', $request-uri-after, '&amp;xsl=', $XSL_URI, '&amp;lang=', $LANG, '&amp;expr=', $EXPR_STRING,'&amp;user_type=',$user, '&amp;login=', $login)"/>'-->
		postHref('<xsl:value-of select="concat('xml=', $request-uri-before, 'page=', @nav-page, '|expr=', $EXPR_STRING, '&amp;', $request-uri-after, '&amp;xsl=', $XSL_URI, '&amp;lang=', $LANG, '&amp;expr=', $EXPR_STRING,'&amp;user_type=',$user, '&amp;login=', $login)"/>')
	</xsl:attribute>
</xsl:template>

<xsl:template match="functions/item" mode="submit">
	<!-- create a form page -->
	<xsl:param name="record" />
	<table border="{$border}" align="center">	
		<xsl:apply-templates select="." mode="form">
			<xsl:with-param name="record" select="$record"/>
		</xsl:apply-templates>
	</table>
</xsl:template>

<xsl:template match="functions/item[@type='home']" mode="submit">

	<!-- create a page with a button to the home page -->
	<table>	
		<tr>
			<td align="center">
				<xsl:apply-templates select="." mode="form"/>
			</td>
		</tr>
	</table>
</xsl:template>

<xsl:template match="functions/item" mode="form">
	<!-- create a form  with a button to submit data and another to the home page -->
	<xsl:param name="record" />
<xsl:comment><xsl:apply-templates select="@type"/></xsl:comment>
<xsl:comment><xsl:apply-templates select="@action"/></xsl:comment>
<form>

	<xsl:attribute name="action">
		<xsl:apply-templates select="@action"/>
	</xsl:attribute>
	<xsl:attribute name="name">
		<xsl:apply-templates select="@name"/>
	</xsl:attribute>
	<xsl:attribute name="method">
		<xsl:apply-templates select="@method"/>
	</xsl:attribute>
	<xsl:attribute name="onSubmit">
		<xsl:apply-templates select="@onSubmit"/>
	</xsl:attribute>
	<xsl:attribute name="target">
		<xsl:apply-templates select="@target"/>
	</xsl:attribute>
	<xsl:attribute name="accept-charset">
		<xsl:text>ISO-8859-1</xsl:text>
	</xsl:attribute>
	<tr>
		<td>
			<table>
	<xsl:choose>
		<xsl:when test="@type='home'">
			<input type="hidden" name="xml" value="{$CGI//xml_back}"/>
			<input type="hidden" name="function" value="home"/>
		</xsl:when>
		<xsl:when test="@type='delete'">
			<xsl:apply-templates select="$record/field" mode="show">
				<xsl:with-param name="item" select="item/item"/>
			</xsl:apply-templates>
		</xsl:when>
		<xsl:when test="@type='insert'">
			<xsl:apply-templates select="item/item[@type!='hidden' and @type!='submit' and @type!='button']" mode="form"/>
		</xsl:when>
		<xsl:when test="$record">
			<xsl:apply-templates select="$record/field" mode="form">
				<xsl:with-param name="item" select="item/item"/>
			</xsl:apply-templates>
		</xsl:when>
	</xsl:choose>
			</table>
		</td>
	</tr>
	<xsl:apply-templates select="item/item[@type='hidden']"/>

	<xsl:apply-templates select="$CGI/*[name()='lang' or name()='user_type' or name()='busca' or name()='xml_back' or name()='login']" mode="form"/>

	<xsl:if test="@type!='home'">
		<xsl:apply-templates select="$CGI/*[name()='function']" mode="form"/>
	</xsl:if>

	<input type="hidden" name="xsl_back" value="{$CONTROL-CONTENT//functions/item[@type='home']/item/item[@name='xsl']/@value}"/>
	<input type="hidden" name="script_back" value="http://{$HTTP_HOST}{$CONTROL-CONTENT//functions/item[@type='home']/@action}"/>

	<tr>
		<td>
			<table width= "100%">
		<tr>
		<td align="right" width="50%">
			<xsl:apply-templates select="item/item[@type='submit']" mode="forms"/>
		</td>
		<td align="left">
			<xsl:apply-templates select="item/item[@type='button' and @name='home']" mode="forms">
				<xsl:with-param name="mfn"><xsl:if test="$record"><xsl:value-of  select="$record/@mfn"/></xsl:if></xsl:with-param>
			</xsl:apply-templates>
		</td>
		</tr>
		</table>	
		</td>
	</tr>
</form>
</xsl:template>
<xsl:template match="functions/item[@type='show']" mode="form">
	<!-- create a form  with a button to the home page -->
	<xsl:param name="record" />
	<tr>
		<td width="100%">
			<table width="100%" cellpadding="6">
				<xsl:if test="$record">
					<xsl:apply-templates select="$record/field" mode="show">
						<xsl:with-param name="item" select="item/item"/>
					</xsl:apply-templates>
				</xsl:if>
			</table>
		</td>
	</tr>
		<tr>
		<td align="center">
			<xsl:apply-templates select="item/item[@type='button' and @name='home']" mode="forms"/>
		</td>
		</tr>
</xsl:template>

<xsl:template match="record/field" mode="form" >
	<!-- create the input data items of the form, also considering the data from database -->
	<xsl:param name="item" />

	<xsl:variable name="chamada" select="@name"/>
	<xsl:variable name="itemfield" select="$item[@name=$chamada]"/>


<xsl:comment><xsl:value-of select="@name"/></xsl:comment>
<xsl:comment><xsl:value-of select="$chamada"/></xsl:comment>
<xsl:comment><xsl:value-of select="$itemfield/@label"/></xsl:comment>
<xsl:comment><xsl:value-of select="$item[@name=$chamada]/@label"/></xsl:comment>
<xsl:comment><xsl:value-of select="occ"/></xsl:comment>


	<xsl:choose>
	<xsl:when test="$itemfield/@label!=''">
		<xsl:apply-templates select="$itemfield" mode="form">
			<xsl:with-param name="field" select="."/>
		</xsl:apply-templates>
	</xsl:when>
	<xsl:otherwise>
		<input type="hidden" name="{@name}" value="{occ}"/>
	</xsl:otherwise>
	</xsl:choose>
</xsl:template>



<xsl:template match="record/field" mode="show">
	<!-- show the data from a database record -->
	<xsl:param name="item" />
	<xsl:variable name="chamada" select="@name"/>
	<xsl:variable name="itemfield" select="$item[@name = $chamada]"/>
	<xsl:choose>
	<xsl:when test="$itemfield/@label!=''">
		<xsl:apply-templates select="$itemfield" mode="show">
			<xsl:with-param name="field" select="."/>
		</xsl:apply-templates>
	</xsl:when>
	<xsl:otherwise>
		<input type="hidden" name="{@name}" value="{occ}"/>
	</xsl:otherwise>
	</xsl:choose>
</xsl:template>

<xsl:template match="item" mode="form">
	<!-- create an input data item  -->
	<xsl:param name="field"/>
	<tr>
		<td align="right" valign="top" class="label">
			<xsl:apply-templates select="@label"/>
		</td>
		<td align="left" valign="top" class="value">
			<xsl:apply-templates select="." mode="input">
				<xsl:with-param name="field" select="$field"/>
			</xsl:apply-templates>
			<span class="help">
			<xsl:value-of select="@help"/>
			</span>
		</td>
	</tr>
</xsl:template>
<xsl:template match="item[@type='textarea']" mode="form">
	<!-- create an input data item, whose type is textarea
	-->
	<xsl:param name="field"/>
	<tr>
		<td align="right" valign="top" class="label">
			<xsl:apply-templates select="@label"/>
		</td>
		<td align="left" valign="top">
			<span class="help">
			<xsl:value-of select="@help"/>
			</span>
		</td>
	</tr>
	<tr>
		<td align="right" valign="top" class="label">
		</td>
		<td align="left" valign="top">
			<xsl:apply-templates select="." mode="input">
				<xsl:with-param name="field" select="$field"/>
			</xsl:apply-templates>
		</td>
	</tr>
</xsl:template>
<xsl:template match="item" mode="show">
	<!-- show the field content of a record -->
	<xsl:param name="field"/>

	<tr>
		<td align="right" valign="top" class="label">
			<xsl:apply-templates select="@label"/>
		</td>
		<td align="left">
			<xsl:apply-templates select="." mode="output">
				<xsl:with-param name="field" select="$field"/>
			</xsl:apply-templates>
		</td>
	</tr>
</xsl:template>
<xsl:template match="item[@type='hidden']">
	<!-- create an input type hidden -->
	<xsl:apply-templates select="@label"/>
		<input type="{@type}" name="{@name}" size="{@size}" value="{@value}"></input>&#160;
</xsl:template>


<xsl:template match="item[@type='textarea']" mode="input">
	<!-- create an input type textarea -->
	<xsl:param name="field" />

	<textarea name="{@name}" rows="{@rows}" cols="{@cols}" onBlur="{@onBlur}" title="{@title}"><xsl:if test="$field"><xsl:apply-templates select="$field" mode="input"/></xsl:if></textarea>&#160;
</xsl:template>

<xsl:template match="item[@type='text']" mode="input">
	<!-- create an input type text -->
	<xsl:param name="field" />

	<input type="{@type}" name="{@name}" size="{@size}"  onBlur="{@onBlur}" maxlength="{@maxl}" title="{@title}"><xsl:attribute name="value"><xsl:if test="$field"><xsl:apply-templates select="$field" mode="input"/></xsl:if></xsl:attribute></input>&#160;
</xsl:template>

<xsl:template match="item" mode="output">
	<!-- show a field content -->
	<xsl:param name="field" />
	<span class="info"><xsl:apply-templates select="$field"/></span>
</xsl:template>

<xsl:template match="item[@type='textarea']" mode="output">
	<!-- show a field content that is repetitive -->
	<xsl:param name="field" />
	<span class="info"><xsl:apply-templates select="$field" mode="occ"/></span>
</xsl:template>

<xsl:template match="item[@name='start-date' or @name='end-date']" mode="output">
	<!-- show a field content whose type is date -->
	<xsl:param name="field" />
	<span class="info"><xsl:apply-templates select="$field"/></span>
</xsl:template>


<xsl:template match="item[@type='date']" mode="input">
	<!-- create an input data item to date -->
<xsl:param name="field" />

	<xsl:variable name="id" select="@value"/>
	<xsl:variable name="attach" select="$CONTROL-CONTENT//attach[@id=$id]"/>

	<xsl:variable name="option"><xsl:if test="$field"><xsl:apply-templates select="$field/occ"/><xsl:if test="$field/occ='' or not($field/occ)"><xsl:value-of select="$attach/@defaultValue"/></xsl:if></xsl:if><xsl:if test="not($field)"><xsl:apply-templates select="$attach/@defaultValue"/></xsl:if></xsl:variable>

	<select name="{@name}" title="{@title}">

		<xsl:if test="$attach">
		<xsl:apply-templates select="document($attach/@file)//list[@name='Year']/option" mode="options">
			<xsl:with-param name="option" select="substring($option, 1,4)"/>
		</xsl:apply-templates>
		</xsl:if>
	</select>

	<select name="{@name}" title="{@title}">
		<xsl:if test="$attach">
			<xsl:apply-templates select="document($attach/@file)//list[@name='Month']/option" mode="options">
			<xsl:with-param name="option" select="substring($option, 5,2)"/>
		</xsl:apply-templates>
		</xsl:if>
	</select>

	<select name="{@name}" title="{@title}">
		<xsl:if test="$attach">
		<xsl:apply-templates select="document($attach/@file)//list[@name='Day']/option" mode="options">
			<xsl:with-param name="option" select="substring($option, 7,2)"/>
		</xsl:apply-templates>
		</xsl:if>
	</select>

  </xsl:template>

<xsl:template match="item[@name='url']" mode="output">
	<!-- show a field content whose type is an URL-->
	<xsl:param name="field" />
	<a href="{$field/occ}" target="_novo"><xsl:apply-templates select="$field"/></a>
</xsl:template>

<xsl:template match="item[@type='combo' or @type='list']" mode="output">
	<!-- show a field content whose type is a code and was inserted using a list or a combobox -->
	<xsl:param name="field" />

	<xsl:variable name="id" select="@value"/>
	<xsl:variable name="attach" select="$CONTROL-CONTENT//attach[@id=$id]"/>

	<xsl:if test="$attach">
		<xsl:variable name="option" select="$field/occ"/>
		<xsl:apply-templates select="document($attach/@file)//list/option[c=$option]" mode="output"/>
	</xsl:if>
</xsl:template>

<xsl:template match="item[@type='combo' or @type='list']" mode="input">
	<!-- create an input data item type list or combobox -->
	<xsl:param name="field" />

	<xsl:variable name="id" select="@value"/>
	<xsl:variable name="attach" select="$CONTROL-CONTENT//attach[@id=$id]"/>

	<select name="{@name}" title="{@title}">
		<xsl:if test="@type='list'">
			<xsl:attribute name="multiple">1</xsl:attribute>
		</xsl:if>

		<xsl:variable name="option"><xsl:if test="$field"><xsl:apply-templates select="$field/occ"/><xsl:if test="$field/occ='' or not($field/occ)"><xsl:value-of select="$attach/@defaultValue"/></xsl:if></xsl:if><xsl:if test="not($field)"><xsl:apply-templates select="$attach/@defaultValue"/></xsl:if></xsl:variable>

		<xsl:if test="$attach">
			<xsl:apply-templates select="document($attach/@file)//list/option" mode="options">
				<xsl:with-param name="option" select="$option"/>
			</xsl:apply-templates>
		</xsl:if>
	</select>
</xsl:template>

<xsl:template match="item[@name='status']" mode="output">
	<!-- show a field content that is the record status -->
	<xsl:param name="field" />
		<xsl:variable name="option" select="$field/occ"/>

	<xsl:apply-templates select="$CONTROL-CONTENT//status-list/item[@type='record']/item[@id=$option]" mode="output"/>
</xsl:template>

<xsl:template match="item[@name='status']" mode="input">
	<!-- create an input data item of  a field content that is content status -->
	<xsl:param name="field" />
	<xsl:choose>
		<xsl:when test="$CONTROL-CONTENT//user-type/item[@id=$user]/function-list/item[@rid='changeStatus']">
			<select name="{@name}" title="{@title}">
				<xsl:apply-templates select="$CONTROL-CONTENT//status-list/item[@type='record']/item" mode="options">
					<xsl:with-param name="option" select="$field/occ"/>
				</xsl:apply-templates>
			</select>
		</xsl:when>
		<xsl:otherwise>
			<xsl:variable name="value" select="$field/occ"/>
			<xsl:apply-templates select="$CONTROL-CONTENT//status-list/item[@type='record']/item[@id=$value]" mode="output"/>
			<input type="hidden" name="{@name}" value="2"/>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>

<xsl:template match="list/option" mode="options">
	<!-- create a option of an HTML select element -->
	<xsl:param name="option"/>
	<option value="{c}">
		<xsl:if test="c=$option"><xsl:attribute name="selected">true</xsl:attribute></xsl:if>
		<xsl:value-of select="v"/>
	</option>
	
</xsl:template>

<xsl:template match="list/option" mode="output">
	<!-- show a field content that was inserted using a HTML select element -->
	<span class="info"><xsl:value-of select="v"/></span>
</xsl:template>

<xsl:template match="item[@type='status']" mode="options">
	<!-- create a option of an HTML select element to the content status-->
	<xsl:param name="option"/>
	<option value="{@id}">
		<xsl:if test="@id=$option"><xsl:attribute name="selected">true</xsl:attribute></xsl:if>
		<xsl:value-of select="@label"/>
	</option>
	
</xsl:template>

<xsl:template match="item[@type='status']" mode="output">
	<!-- show a field content that is the content status -->
	<span class="{@css}"><xsl:value-of select="@label"/></span>
</xsl:template>

<xsl:template match="item[@type='submit']" mode="forms">
	<!-- create an input data item type submit -->
	<input type="{@type}" name="{@name}" size="{@size}" value="{@value}"></input>&#160;
</xsl:template>

<xsl:template match="item[@type='button']" mode="forms">
	<!-- create an input data item type button -->
	<input type="{@type}" name="{@name}" size="{@size}" value="{@value}"></input>&#160;
</xsl:template>

<xsl:template match="item[@type='button' and @name='home']" mode="forms">
	<!-- create an input data item type button that executes 'go back to home'-->
	<xsl:param name="mfn"/>

	<xsl:variable name="url">http://<xsl:value-of select="$HTTP_HOST"/><xsl:apply-templates select="$CONTROL-CONTENT//links/item[@id='home']"/><xsl:value-of select="$CGI_PARAMS"/>&amp;mfn=<xsl:value-of select="$mfn"/></xsl:variable>
	<input type="{@type}" name="{@name}" size="{@size}" value="{@value}" onClick="window.location='{$url}';"></input>&#160;
</xsl:template>

<xsl:template match="cgi/*" mode="form">
	<!-- create an input data item type hidden to a CGI Variable -->
	<input type="hidden" name="{name()}" value="{.}"/>
</xsl:template>

<!-- create a link -->
<xsl:template match="links/item"><xsl:apply-templates select="item/@value"/></xsl:template>


<!-- create a part of a link using the CGI Variables -->
<xsl:template match="cgi/*" mode="link">&amp;<xsl:value-of select="concat(name(),'=',.)"/></xsl:template>


<xsl:template match="links" mode="menu">
	<!-- create a vertical menu -->
	<xsl:param name="moreParams"/> 
	<xsl:param name="label"/>

	<table border="{$border}">
	<xsl:apply-templates select="item" mode="menu" >
		<xsl:with-param name="moreParams" select="$moreParams"/> 
		<xsl:with-param name="label" select="$label"/>
	</xsl:apply-templates>
	</table>
</xsl:template>

<xsl:template match="links/item[@menu='home']" mode="menu">
	<!-- create an item of a vertical menu -->
	<xsl:param name="moreParams"/> 
	<xsl:param name="label"/>
	<tr>
		
		<td class="menu-option">
			<xsl:apply-templates select="." mode="link">
				<xsl:with-param name="moreParams" select="$moreParams"/> 
				<xsl:with-param name="label" select="$label"/>
			</xsl:apply-templates>
		</td>
	</tr>
</xsl:template>

<xsl:template match="links/item[@menu='record']" mode="menu-horizontal">
	<!-- create an item of a horizontal menu -->
	<xsl:param name="moreParams"/> 
	<xsl:param name="label"/>
		
	<td class="menu-option-horizontal">
		<xsl:apply-templates select="." mode="link">
			<xsl:with-param name="moreParams" select="$moreParams"/> 
			<xsl:with-param name="label" select="$label"/>
		</xsl:apply-templates>
	</td>
</xsl:template>

<xsl:template match="links/item" mode="link">
	<!-- create an link that executes a function -->

	<xsl:param name="moreParams"/> 
	<xsl:param name="label"/>

	<xsl:variable name="rid" select="@id"/>
	<xsl:if test="$CONTROL-CONTENT//user-type/item[@id=$user]/function-list/item[@rid=$rid]">
	<a>
		<xsl:attribute name="href">
			<xsl:apply-templates select="." /><xsl:value-of select="$moreParams"/>&amp;function=<xsl:value-of select="@id"/><xsl:value-of select="$CGI_PARAMS"/>
		</xsl:attribute>
		<xsl:choose>
			<xsl:when test="$label!=''">
				<xsl:value-of select="$label"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="@label"/>
			</xsl:otherwise>
		</xsl:choose>
	</a>
	</xsl:if>
</xsl:template>

<xsl:template match="links/item[@scope='system']" mode="link">
	<!-- create an link that executes a system function -->
	<xsl:param name="moreParams"/> 
	<xsl:param name="label"/>

	<xsl:variable name="rid" select="@id"/>
	<xsl:if test="$CONTROL-CONTENT//user-type/item[@id=$user]/function-list/item[@rid=$rid]">
		<xsl:if test="@status!=$SYSTEM_STATUS">
			<a>
			<xsl:attribute name="href">
				<xsl:apply-templates select="." /><xsl:value-of select="$moreParams"/>&amp;function=<xsl:value-of select="@id"/><xsl:value-of select="$CGI_PARAMS"/>
			</xsl:attribute>
			<xsl:choose>
				<xsl:when test="$label!=''">
					<xsl:value-of select="$label"/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="@label"/>
				</xsl:otherwise>
			</xsl:choose>
			</a>		
		</xsl:if>
	</xsl:if>
</xsl:template>

<xsl:template match="links/item[@id='unlock']" mode="link">
	<!-- create an link that executes the unlock function -->
	<xsl:param name="moreParams"/> 
	<xsl:param name="label"/>

	<xsl:variable name="rid" select="@id"/>
	<xsl:variable name="statusdb" select="document($CONTROL-CONTENT//attach[@id='status-db']/@file)//item"/>

	<xsl:if test="$CONTROL-CONTENT//user-type/item[@id=$user]/function-list/item[@rid=$rid]">
		<xsl:if test="$statusdb[@type='statusdb']='locked' or $statusdb[@type='locked']!='0'">
			<a>
			<xsl:attribute name="href">
				<xsl:apply-templates select="." /><xsl:value-of select="$moreParams"/>&amp;function=<xsl:value-of select="@id"/><xsl:value-of select="$CGI_PARAMS"/>
			</xsl:attribute>
			<xsl:choose>
				<xsl:when test="$label!=''">
					<xsl:value-of select="$label"/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="@label"/>
				</xsl:otherwise>
			</xsl:choose>
			</a>		
		</xsl:if>
	</xsl:if>
</xsl:template>

<xsl:template match="item" mode="css">
	<!-- write a label using css -->
	<div  class="{@css}">
		<xsl:apply-templates select="." mode="text"/>
		<br/>
	</div>
</xsl:template>

<xsl:template match="functions/item|functions/item/item" mode="css">
	<!-- write a label using css -->
	<div class="header">
		<xsl:apply-templates select="@label"/>
	</div>
</xsl:template>

<xsl:template match="functions" mode="css">
	<!-- write a label using css -->
	<div class="title">
		<xsl:apply-templates select="@label"/>
	</div>
</xsl:template>

<xsl:template match="functions/item" mode="body-middle-left">
	<!-- create a page form to the functions applied to records -->
	<xsl:param name="record"/>
	<xsl:variable name="functionType" select="@type"/>
	<table width="100%">
	<tr>
		<td valign="top" align="center">
			<xsl:apply-templates select="./item" mode="css" />
		</td>
	</tr>
	<tr>
		<td align="center" width="100%">
			<table width="60%">
			<xsl:apply-templates select="$CONTROL-CONTENT//messages/message[@function=$functionType]/item[@class='info']"/><br/>
			</table>
		</td>
	</tr>
	<tr>
		<td>
			<xsl:apply-templates select="." mode="submit">
				<xsl:with-param name="record" select="$record"/>
			</xsl:apply-templates><br/>	
		</td>
	</tr>
			
	</table>
</xsl:template>


<!-- write the content of a field -->
<xsl:template match="field"><xsl:value-of select="occ"/></xsl:template>

<!-- write the content of a field that is repetitive-->
<xsl:template match="field" mode="occ">
	<xsl:apply-templates select="occ" mode="occ"/>
</xsl:template>

<!-- write the content of a field that is repetitive-->
<xsl:template match="occ" mode="occ"><xsl:value-of select="."/><br/>
</xsl:template>

<!-- write the content of a field -->
<xsl:template match="field" mode="input">
	<xsl:apply-templates select="occ" mode="input"/>
</xsl:template>

<!-- write the content of a field that is repetitive-->
<xsl:template match="occ" mode="input"><xsl:value-of select="."/><xsl:text>
</xsl:text>
</xsl:template>

<xsl:template match="name/occ" mode="external-link">

<!-- create a link to the event site -->

	<xsl:param name="url"/>
	<xsl:choose>
		<xsl:when test="$url!=''">
			<a href="{$url}" target="_ext_link">
				<xsl:value-of select="."/>
			</a>
		</xsl:when>
		<xsl:otherwise>
				<xsl:value-of select="."/>
		</xsl:otherwise>
	</xsl:choose>
	
</xsl:template>

<xsl:template match="isis-status">
<!-- show the isis-status -->
	<xsl:if test="$CONTROL-CONTENT//user-type/item[@id=$user]/function-list/item[@rid='unlock']">
		
		<xsl:variable name="myId" select="occ"/>
		<td>
			<xsl:apply-templates select="$CONTROL-CONTENT//status-list//item[@type='isis']/item[@id = $myId]" mode="output"/>
		</td>
	</xsl:if>
</xsl:template>

</xsl:stylesheet>
