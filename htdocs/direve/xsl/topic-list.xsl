<?xml version="1.0" encoding="ISO-8859-1"?>

<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="html" encoding="iso-8859-1"/>
   <xsl:output method="html" indent="yes"/>

   <xsl:template match="/">
		<xsl:apply-templates select="." mode="html"/>
   </xsl:template>

   <xsl:template match="*" mode="html">
		<html>
			<head>
				<style>
					body { color: Black; font-size : 12px; font-weight : bold; font-family : Verdana; }
					table { color: Black; font-size : 12px; font-weight : bold; font-family : Verdana; }
				</style>
				<script language="JavaScript">
					var tabList = new Array ( 
						new Array (
							{
								type: "empty"
							},
							{
								type: "header",
								name: "title",
								value: "Área Temática"
							},
							{
								type: "header",
								name: "key",
								value: "Chave para pesquisa"
							},
							null
						),
						<xsl:apply-templates select="/root/topic-list/topic"/>
						null
					);

					function emptyLine ( row )
					{
						tabList[row] = new Array ();
						tabList[row][0] = newItem("control","control","");
						tabList[row][1] = newItem("text","title","");
						tabList[row][2] = newItem("text","key","");
						tabList[row][3] = null;
					}
				</script>
				<script language="JavaScript" src="/tabEdit/tabEdit.js">
				</script>
			</head>
			<body bgcolor="Silver" onLoad="javascript:loadFrames();">
				<table width="100%" cellpadding="0" cellspacing="0">
					<tr>
						<td width="30%" align="left">
							<a href="javascript:newLine();"><img src="/tabEdit/image/newline.gif" border="0" alt=" new "/></a>
							<a href="javascript:insertLine(true);"><img src="/tabEdit/image/insertline.gif" border="0" alt=" insert "/></a>
							&#160;
							<a href="javascript:appendSelected();"><img src="/tabEdit/image/append.gif" border="0" alt=" append "/></a>
							<a href="javascript:copySelected();"><img src="/tabEdit/image/copy.gif" border="0" alt=" copy "/></a>
							&#160;
							<a href="javascript:downSelected();"><img src="/tabEdit/image/movebottom.gif" border="0" alt=" move bottom "/></a>
							<a href="javascript:moveSelected();"><img src="/tabEdit/image/move.gif" border="0" alt=" move to"/></a>
							&#160;
							<a href="javascript:deleteSelected();"><img src="/tabEdit/image/delete.gif" border="0" alt=" delete "/></a>
						</td>
						<td width="40%" align="center"><a href="javascript:save();"><img src="/tabEdit/image/save.gif" border="0" alt=" save "/></a></td>
						<td width="30%" align="right"><a href="javascript:parent.window.close();"><img src="/tabEdit/image/exit.gif" border="0" alt=" exit "/></a></td>
					</tr>
				</table>
				<form action="/direve/xmlRoot.php" method="post" name="formHidden" target="saved">
					<input type="hidden" name="xmlBuffer" value=""/>
					<input type="hidden" name="xsl" value="tabEdit/saved.xsl"/>
					<input type="hidden" name="xmlSave" value="{/root/http-info/cgi/xml}"/>
					<input type="hidden" name="xslSave" value="direve/P/topic-list-save.xsl"/>
<!--
<input type="hidden" name="debug" value="xmlSave"/>
-->
				</form>
			</body>
		</html>
   </xsl:template>

   <xsl:template match="topic">
		new Array (
			{
				type: "control",
				name: "control",
				selected: false,
				checked: false,
				move: false,
				deleted: false
			},
			<xsl:apply-templates select="@*"/>
			null
		),
	</xsl:template>

   <xsl:template match="@*">
		{
			type: "text",
			name: "<xsl:value-of select="name()"/>",
			value: "<xsl:value-of select="."/>"
		},
	</xsl:template>

</xsl:stylesheet>