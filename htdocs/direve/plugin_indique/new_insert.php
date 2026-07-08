<?php
function getListNumber($range) {
    $array = explode('-',$range);
    $init = $array[0];
    $end = $array[1];

    for($i=$init;$i<=$end;$i++) {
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
        <link rel="stylesheet" href="css/direve.css" type="text/css" media="screen"/>
        <script language="JavaScript" src="js/direve.js" type="text/JavaScript"></script>
    </head>

    <body onload="javascript:window.name='census'">
        <table width="55%" border="0" align="center" cellpadding="0" cellspacing="0">
            <tr align="center" valign="middle">
                <td colspan="3"><h1>Diret&oacute;rio de Eventos da BVS - Indica&ccedil;&atilde;o de Evento</h1></td>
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
                    <form action="/cgi-bin/wxis.exe" method="post" name="census" target="census" id="census" onsubmit="return validateForm(document.census.elements['start-date'],document.census.elements['end-date'],this); window.close();">
                        <table border="0" align="center">
                            <tr>
                                <td><table>
                                        <tr>
                                            <td align="right" valign="top" nowrap="nowrap" class="label">Nome do
                                                Evento</td>
                                            <td align="left" valign="top" class="value"><input type="text" name="name" size="50" onblur="" maxlength="" title="Nome do Evento" value="" />
                                                <span class="help"></span></td>
                                        </tr>
                                        <tr>
                                            <td align="right" valign="top" nowrap="nowrap" class="label">Data Inicial</td>
                                            <td align="left" valign="top" class="value"> <select name="start-date" id="start-date" title="Data Inicial">
                                                    <option value="#" selected="selected">Ano</option>
<?php
$currentYear = date("Y");
                                                    $nextYear = $currentYear + 5;
                                                    getListNumber("$currentYear-$nextYear");
                                                    ?>
                                                </select>
                                                <select name="start-date" id="start-date" title="Data Inicial">
                                                    <option value="" selected="selected">M&ecirc;s</option>
<?php
getListNumber("1-12");
                                                    ?>
                                                </select>
                                                <select name="start-date" title="Data Inicial">
                                                    <option value="" selected="selected">Dia</option>
<?php
getListNumber("1-31");
                                                    ?>
                                                </select>
                                                <span class="help"></span></td>
                                        </tr>
                                        <tr>
                                            <td align="right" valign="top" nowrap="nowrap" class="label">Data Final</td>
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
                                                </span>
                                                <select name="end-date" title="Data Final">
                                                    <option value="#" selected="selected">Dia</option>
<?php
getListNumber("1-31");
                                                    ?>
                                                </select>
                                                <span class="help"> </span></td>
                                        </tr>
                                        <tr>
                                            <td align="right" valign="top" nowrap="nowrap" class="label">Site:</td>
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
    