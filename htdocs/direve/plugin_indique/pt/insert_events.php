<?php
ini_set('display_errors', false);
function getListNumber($range)
{
    $array = explode('-',$range);
    $init = $array[0];
    $end = $array[1];

    for($i=$init;$i<=$end;$i++)
    {
        if ($i < 10) {
            $p = "0$i";
        } else {
            $p = $i;
        }
        
        print "\t<option value=\"$p\">$p</option>\t\n";
    }

}
?>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>:: Diret&oacute;rio de Eventos da BVS ::</title>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
<link href="../css/direve.css" rel="stylesheet" type="text/css" />
<script language="JavaScript" src="../js/direve.js" type="text/JavaScript"></script>
</head>

<body onload="javascript:window.name='census'">

<table width="55%" border="0" align="center" cellpadding="0" cellspacing="0">
  <tr align="center" valign="middle"> 
    <th colspan="3">
		<h1>Diret&oacute;rio de Eventos da BVS</h1>
		<h2>Indica&ccedil;&atilde;o de Evento</h2>
	</th>
  </tr>
  <tr> 
    <td width="0%">&nbsp;</td>
    <td width="100%">&nbsp;</td>
    <td width="0%">&nbsp;</td>
  </tr>
  <tr> 
    <td>&nbsp;</td>
    <td> 
      <!--insert-->
      <!--/cgi-bin/wxis.exe-->
      <form action="/cgi-bin/wxis.exe" method="POST" name="census" target="census" id="census" onsubmit="return validateForm(document.census.elements['start-date'],document.census.elements['end-date'],this); window.close();">
        <table border="0" align="center">
          <tr> 
            <td><table>
                <tr> 
                  <td align="right" valign="top" nowrap="nowrap" class="label">Nome 
                    do Evento</td>
                  <td align="left" valign="top" class="value"><input type="text" name="name" size="50" onblur="" maxlength="" title="Nome do Evento" value="" /> 
                    <span class="help"></span></td>
                </tr>
                <tr> 
                  <td align="right" valign="top" nowrap="nowrap" class="label">Data 
                    Inicial</td>
                  <td align="left" valign="top" class="value"> <select name="start-date" id="start-date" title="Data Inicial">
                      <option value="#" selected="selected">Ano</option>
                      <?php
                      $currentYear = date("Y");
                      $nextYear = $currentYear + 5;
                      getListNumber("$currentYear-$nextYear");
                      ?>
                    </select> <select name="start-date" id="start-date" title="Data Inicial">
                      <option value="" selected="selected">M&ecirc;s</option>
                      <?php
                      getListNumber("1-12");
                      ?>
                    </select> <select name="start-date" title="Data Inicial">
                      <option value="" selected="selected">Dia</option>
                      <?php
                     getListNumber("1-31");
                     ?>
                    </select> <span class="help"></span></td>
                </tr>
                <tr> 
                  <td align="right" valign="top" nowrap="nowrap" class="label">Data 
                    Final</td>
                  <td align="left" valign="top" class="value"> <span class="help"> 
                    <select name="end-date" id="end-date" title="Data Final">
                      <option value="#" selected="selected">Ano</option>
                      <?php
                      $currentYear = date("Y");
                      $nextYear = $currentYear + 5;
                      getListNumber("$currentYear-$nextYear");
                      ?>
                    </select>
                    </span> <span class="help"> 
                    <select name="end-date" id="end-date" title="Data Final">
                      <option value="#" selected="selected">M&ecirc;s</option>
                      <?php
                      getListNumber("1-12");
                      ?>
                    </select>
                    </span> <select name="end-date" title="Data Final">
                      <option value="#" selected="selected">Dia</option>
                      <?php
                      getListNumber("1-31");
                      ?>
                    </select> <span class="help"> </span></td>
                </tr>
                <tr> 
                  <td align="right" valign="top" nowrap="nowrap" class="label">Site 
                    Web:</td>
                  <td align="left" valign="top" class="value"><input type="text" name="url" size="50" onblur="javascript:completeUrl(this);" maxlength="" title="" value="" /> 
                    <span class="help"></span></td>
                </tr>
                <tr> 
                  <td align="right" valign="top" nowrap="nowrap" class="label">Cidade</td>
                  <td align="left" valign="top" class="value"><input type="text" name="city" size="20" onblur="" maxlength="" title="Cidade" value="" /> 
                    <span class="help"></span></td>
                </tr>
                <tr> 
                  <td align="right" valign="top" nowrap="nowrap" class="label">País</td>
                  <td align="left" valign="top" class="value"><select name="country" title="País">
                      <option value="BR" selected="selected">Brasil</option>
                      <option value="-">------</option>
                      <option value="AF">Afeganist&atilde;o</option>
                      <option value="ZA">Africa do Sul</option>
                      <option value="AL">Alb&acirc;nia</option>
                      <option value="DD">Alemanha, R. Democr&aacute;t.</option>
                      <option value="DE">Alemanha, R. Federal</option>
                      <option value="HV">Alto Volta</option>
                      <option value="AD">Andorra</option>
                      <option value="AO">Angola</option>
                      <option value="AQ">Ant&aacute;rtida</option>
                      <option value="AG">Ant&iacute;gua</option>
                      <option value="AN">Antilhas Holandesas</option>
                      <option value="SA">Ar&aacute;bia Saudita</option>
                      <option value="DZ">Arg&eacute;lia</option>
                      <option value="AR">Argentina</option>
                      <option value="AU">Austr&aacute;lia</option>
                      <option value="AT">Austria</option>
                      <option value="BS">Bahamas</option>
                      <option value="BD">Bangladesh</option>
                      <option value="BB">Barbados</option>
                      <option value="BH">Bar&eacute;m</option>
                      <option value="BE">B&eacute;lgica</option>
                      <option value="BZ">Belice</option>
                      <option value="BM">Bermudas</option>
                      <option value="BU">Birm&acirc;nia</option>
                      <option value="BO">Bol&iacute;via</option>
                      <option value="BW">Botsuana</option>
                      <option value="BN">Brunei</option>
                      <option value="BG">Bulg&aacute;ria</option>
                      <option value="BI">Burundi</option>
                      <option value="BT">But&atilde;o</option>
                      <option value="CM">Camar&otilde;es</option>
                      <option value="CA">Canad&aacute;</option>
                      <option value="QA">Catar</option>
                      <option value="TD">Chade</option>
                      <option value="CL">Chile</option>
                      <option value="CN">China</option>
                      <option value="CY">Chipre</option>
                      <option value="VA">Cidade do Vaticano</option>
                      <option value="CO">Col&ocirc;mbia</option>
                      <option value="CG">Congo</option>
                      <option value="KR">Cor&eacute;ia</option>
                      <option value="KP">Cor&eacute;ia, R. D. Popular</option>
                      <option value="CI">Costa de Marfin</option>
                      <option value="CR">Costa Rica</option>
                      <option value="KW">Coveite</option>
                      <option value="CU">Cuba</option>
                      <option value="DK">Dinamarca</option>
                      <option value="DM">Dominica</option>
                      <option value="EG">Egito</option>
                      <option value="SV">El Salvador</option>
                      <option value="AE">Emirados Ar&aacute;bes Unidos</option>
                      <option value="EC">Equador</option>
                      <option value="ES">Espanha</option>
                      <option value="US">Estados Unidos</option>
                      <option value="ET">Eti&oacute;pia</option>
                      <option value="FJ">Fiji</option>
                      <option value="FI">Fil&acirc;ndia</option>
                      <option value="PH">Filipinas</option>
                      <option value="TW">Formosa</option>
                      <option value="FR">Fran&ccedil;a</option>
                      <option value="GA">Gab&atilde;o</option>
                      <option value="GH">Gana</option>
                      <option value="GI">Gibraltar</option>
                      <option value="GD">Granada</option>
                      <option value="GR">Gr&eacute;cia</option>
                      <option value="GL">Groenl&acirc;ndia</option>
                      <option value="GP">Guadalupe</option>
                      <option value="GU">Guam</option>
                      <option value="GT">Guatemala</option>
                      <option value="GY">Guiana</option>
                      <option value="GF">Guiana Francesa</option>
                      <option value="GN">Guin&eacute;</option>
                      <option value="GW">Guin&eacute; Bissau</option>
                      <option value="GC">Guin&eacute; Equatorial</option>
                      <option value="HT">Haiti</option>
                      <option value="HN">Honduras</option>
                      <option value="HK">Hong Kong</option>
                      <option value="HU">Hungria</option>
                      <option value="YE">I&ecirc;men</option>
                      <option value="YD">I&ecirc;men Democr&aacute;tico</option>
                      <option value="BV">Ilha Bouvet</option>
                      <option value="NF">Ilha Norfolk</option>
                      <option value="KY">Ilhas Caim&atilde;</option>
                      <option value="KM">Ilhas Comoras</option>
                      <option value="CV">Ilhas do Cabo Verde</option>
                      <option value="PC">Ilhas do Pac&iacute;fico</option>
                      <option value="PU">Ilhas do Pac&iacute;fico (US)</option>
                      <option value="FK">Ilhas Malvinas (Falkl.)</option>
                      <option value="TC">Ilhas Turcas e Caicos</option>
                      <option value="VG">Ilhas Virgens Brit&acirc;n.</option>
                      <option value="IN">India</option>
                      <option value="ID">Indon&eacute;sia</option>
                      <option value="IR">Ir&atilde;</option>
                      <option value="IQ">Iraque</option>
                      <option value="IE">Irlanda</option>
                      <option value="CX">Isla de Navidad</option>
                      <option value="JT">Isla Johnston</option>
                      <option value="NU">Isla Niue</option>
                      <option value="WK">Isla Wake</option>
                      <option value="IS">Isl&acirc;ndia</option>
                      <option value="CT">Islas Canton y Enderbury</option>
                      <option value="CC">Islas Cocos (Keeling)</option>
                      <option value="CK">Islas Cook</option>
                      <option value="FO">Islas Feroe</option>
                      <option value="HM">Islas Heard y Mc Donald</option>
                      <option value="MI">Islas Midway</option>
                      <option value="PN">Islas Pitcairn</option>
                      <option value="SB">Islas Salom&oacute;n Brit&aacute;nico</option>
                      <option value="SJ">Islas Svalbard y Jan Mayen</option>
                      <option value="TK">Islas Tokelau</option>
                      <option value="WF">Islas Wallis y Futuna</option>
                      <option value="IL">Israel</option>
                      <option value="IT">It&aacute;lia</option>
                      <option value="YU">Iugosl&aacute;via</option>
                      <option value="JM">Jamaica</option>
                      <option value="JP">Jap&atilde;o</option>
                      <option value="JO">Jord&acirc;nia</option>
                      <option value="KH">Kampuchea Democr&aacute;tica</option>
                      <option value="KD">Korea, Democratic People's </option>
                      <option value="LD">Lao People's Democratic </option>
                      <option value="LA">Laos</option>
                      <option value="LS">Lesoto</option>
                      <option value="LB">L&iacute;bano</option>
                      <option value="LR">Liberia</option>
                      <option value="LY">L&iacute;bia</option>
                      <option value="LI">Liechtenstein</option>
                      <option value="LU">Luxemburgo</option>
                      <option value="MO">Macao</option>
                      <option value="MG">Madagascar</option>
                      <option value="MY">Mal&aacute;sia</option>
                      <option value="MW">Malavi</option>
                      <option value="MV">Maldivas</option>
                      <option value="ML">Mali</option>
                      <option value="MT">Malta</option>
                      <option value="MA">Marr&oacute;cos</option>
                      <option value="MQ">Martinica</option>
                      <option value="MU">Maur&iacute;cio</option>
                      <option value="MR">Maurit&acirc;nia</option>
                      <option value="MX">M&eacute;xico</option>
                      <option value="MZ">Mo&ccedil;ambique</option>
                      <option value="MC">Monaco</option>
                      <option value="MN">Mong&oacute;lio</option>
                      <option value="MS">Monte Serrat</option>
                      <option value="NA">Nam&iacute;bia</option>
                      <option value="NR">Nauru</option>
                      <option value="NP">Nepal</option>
                      <option value="NI">Nicar&aacute;gua</option>
                      <option value="NE">N&iacute;ger</option>
                      <option value="NG">Nig&eacute;ria</option>
                      <option value="NO">Noruega</option>
                      <option value="NC">Nova Caled&ocirc;nia</option>
                      <option value="NZ">Nova Zel&acirc;ndia</option>
                      <option value="NH">Novas H&eacute;bridas</option>
                      <option value="OM">Om&atilde;</option>
                      <option value="NL">Pa&iacute;ses Baixos</option>
                      <option value="PA">Panam&aacute;</option>
                      <option value="PG">Papua Nova Guin&eacute;</option>
                      <option value="PK">Paquist&atilde;o</option>
                      <option value="PY">Paraguai</option>
                      <option value="PE">Per&uacute;</option>
                      <option value="PF">Polin&eacute;sia Francesa</option>
                      <option value="PL">Pol&ocirc;nia</option>
                      <option value="PR">Porto Rico</option>
                      <option value="PT">Portugal</option>
                      <option value="KE">Qu&ecirc;nia</option>
                      <option value="GB">Reino Unido</option>
                      <option value="CF">Rep. Centro Africa</option>
                      <option value="DO">Rep&uacute;blica Dominicana</option>
                      <option value="RE">Reuni&atilde;o</option>
                      <option value="RO">Rom&ecirc;nia</option>
                      <option value="BY">RSS de Bielorrusia</option>
                      <option value="UA">RSS de Ucrania</option>
                      <option value="RW">Ruanda</option>
                      <option value="PM">S. Pedro y Miguel&oacute;n</option>
                      <option value="EH">Saara Ocidental</option>
                      <option value="AS">Samoa Americana</option>
                      <option value="WS">Samoa Ocidental</option>
                      <option value="KN">San Crist&oacute;bal-Nieves-Anguila</option>
                      <option value="SM">San Marino</option>
                      <option value="SH">Santa Elena</option>
                      <option value="LC">Santa Lucia</option>
                      <option value="ST">S&atilde;o Tom&eacute; e Pr&iacute;ncipe</option>
                      <option value="VC">S&atilde;o Vicente</option>
                      <option value="SC">Seichelles</option>
                      <option value="SN">Senegal</option>
                      <option value="SL">Serra Leoa</option>
                      <option value="SK">Sikkin</option>
                      <option value="SG">Singapura</option>
                      <option value="SY">S&iacute;ria</option>
                      <option value="SO">Som&aacute;lia</option>
                      <option value="LK">Sri Lanka</option>
                      <option value="SZ">Suazil&acirc;ndia</option>
                      <option value="SD">Sud&atilde;o</option>
                      <option value="SE">Su&eacute;cia</option>
                      <option value="CH">Sui&ccedil;a</option>
                      <option value="SR">Suriname</option>
                      <option value="TH">Tail&acirc;ndia</option>
                      <option value="TZ">Tanz&acirc;nia</option>
                      <option value="CS">Tchecollovaquia</option>
                      <option value="NQ">Terra de Maud Dronning</option>
                      <option value="TG">Togo</option>
                      <option value="TO">Tonga</option>
                      <option value="TT">Trinidad e Tobago</option>
                      <option value="TN">Tun&iacute;sia</option>
                      <option value="TR">Turquia</option>
                      <option value="UG">Uganda</option>
                      <option value="UP">United States Pacific</option>
                      <option value="SU">URSS</option>
                      <option value="UY">Uruguai</option>
                      <option value="VU">Vanuatu</option>
                      <option value="VE">Venezuela</option>
                      <option value="VN">Vietn&atilde;</option>
                      <option value="ZR">Zaire</option>
                      <option value="ZM">Z&acirc;mbia</option>
                    </select> <span class="help"></span></td>
                </tr>
              </table></td>
          </tr>
          <input type="hidden" name="observations" size="" value="Evento inserido em <?=date("d/m/Y H:i:s")?> através do site.">
          <input type="hidden" name="IsisScript" size="" value="direve/plugin_indique/insert.xis" />
          <input type="hidden" name="lang" value="pt" />
          <input type="hidden" name="user_type" value="doc" />
          <input type="hidden" name="login" value="doc" />
          <input type="hidden" name="xml_back" value="/cgi-bin/wxis.exe/?IsisScript=direve/admDireve/iyp/iyp.xis|iyp_def=direve/admDireve/diradm.def|page=1|expr=$" />
          <input type="hidden" name="function" value="insert" />
          <!--<input type="hidden" name="xsl_back" value="direve/admDireve/xsl/home.xsl" />-->
          <input type="hidden" name="script_back" value="xmlRoot.php" />
          <tr> 
            <td><table width="100%">
                <tr> 
                  <td align="right" width="50%"><input type="submit" name="Input" size="" value="Enviar" /> 
                  </td>
                  <td align="left"><input type="button" name="home" size="" value="Cancelar" onclick="window.close();" /> 
                  </td>
                </tr>
              </table></td>
          </tr>
        </table>
      </form></td>
    <td>&nbsp;</td>
  </tr>
</table>
<table xmlns:fo="http://www.w3.org/1999/XSL/Format" width="100%">
  <tr>
    <td valign="top" align="center"><div class="header"></div></td>
  </tr>
  <tr>
    <td align="center" width="100%"><table width="60%">
        <br />
      </table></td>
  </tr>
  <tr>
    <td><table border="0" align="center">
        <!--message-->
        <!---->
        <form action="" method="post" name="formMessages" target="" id="formMessages" onsubmit="">
          <tr>
            <td><table>
              </table></td>
          </tr>
          <input type="hidden" name="startHelpText" size="" value="Modifique ou apague o conteúdo do campo" />
          <input type="hidden" name="endHelpText" size="" value=" para prosseguir!" />
          <input type="hidden" name="fieldText" size="" value="O campo " />
          <input type="hidden" name="invalidText" size="" value=" é inválido! " />
          <input type="hidden" name="confirmText" size="" value="Todos os dados estão OK para envio ao nosso banco de dados?" />
          <input type="hidden" name="missingField" size="" value="Por favor, informe o valor do campo " />
          <input type="hidden" name="invalidLastDate" size="" value="Data final anterior a data inicial" />
          <input type="hidden" name="lang2" value="pt" />
          <input type="hidden" name="user_type2" value="doc" />
          <input type="hidden" name="login2" value="doc" />
          <input type="hidden" name="xml_back2" value="http://demo.bvsalud.org/cgi-bin/wxis.exe/?IsisScript=direve/admDireve/iyp/iyp.xis|iyp_def=direve/admDireve/diradm.def|page=1|expr=$" />
          <input type="hidden" name="function2" value="insert" />
          <input type="hidden" name="xsl_back2" value="direve/admDireve/xsl/home.xsl" />
          <input type="hidden" name="script_back2" value="http://demo.bvsalud.org/xml2html/xmlRoot.php" />
          <tr>
            <td><table width="100%">
                <tr>
                  <td align="right" width="50%"></td>
                  <td align="left"></td>
                </tr>
              </table></td>
          </tr>
        </form>
      </table>
     </td>
  </tr>
</table>
</body>
</html>
