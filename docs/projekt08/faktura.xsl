<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <xsl:template name="suma-netto">
        <xsl:param name="wiersze"/>
        <xsl:param name="stawka"/>
        <xsl:param name="suma" select="0"/>
        <xsl:choose>
            <xsl:when test="$wiersze">
                <xsl:variable name="wartosc">
                    <xsl:choose>
                        <xsl:when test="$wiersze[1]/P_12 = $stawka">
                            <xsl:value-of select="$wiersze[1]/P_9A * $wiersze[1]/P_8B"/>
                        </xsl:when>
                        <xsl:otherwise>0</xsl:otherwise>
                    </xsl:choose>
                </xsl:variable>

                <xsl:call-template name="suma-netto">
                    <xsl:with-param name="wiersze" select="$wiersze[position() > 1]"/>
                    <xsl:with-param name="stawka" select="$stawka"/>
                    <xsl:with-param name="suma" select="$suma + number($wartosc)"/>
                </xsl:call-template>
            </xsl:when>

            <xsl:otherwise>
                <xsl:value-of select="$suma"/>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>

    <xsl:template match="/">
        <html lang="pl">
        <head>

        <meta charset="UTF-8"/>
        <title>Faktura</title>
        <style>
            body {
                font-family: Arial, Helvetica, sans-serif;
                font-size: 15px;
                background-image: url("faktura.png");
                background-repeat: no-repeat;

                margin-left: 44px;
                margin-top: 23px;

                width: 854px;
                height: 602px;
            }
            .grid1 {
                display: inline-grid;
                grid-template-columns: 293px 19px 168px 15px 284px;
                grid-template-rows: 88px;

                margin-bottom: 6px;

            }
            .grid1 div:nth-child(odd) {
                <!-- border: 1px solid red; -->
            }
            .grid2 {
                display: inline-grid;
                grid-template-columns: 779px;
            }
            .grid2 div {
                <!-- border: 1px solid red; -->
            }
            .grid3 {
                display: inline-grid;
                grid-template-columns: 387px 4px 387px;
                grid-template-rows: 150px;
            }
            .grid3 div:nth-child(odd) {
                <!-- border: 1px solid red; -->
            }
            .towary{
                display: grid;
                grid-template-columns: 20px 230px 74px 51px 65px 57px 33px 57px 33px 67px 57px 33px;
                grid-template-rows: 49px repeat(5, 24px);

                <!-- border: 1px solid red; -->
            }
            .podsumowanie{
                display: grid;
                grid-template-columns: 48px 57px 33px 69px 57px 33px 57px 33px;
                grid-template-rows: repeat(6, 25px);

                <!-- border: 1px solid red; -->
            }
            div div div {
                <!-- border: 1px solid red; -->
            }

        </style>
        </head>
        <body>
        <div class="grid1">
            <div style="
                padding-top: 15px;
                padding-bottom: 10px;
                padding-left: 50px;
                font-size: 12px; 
                text-align: center;
            ">
                <div style="margin-bottom: 1px;">
                    <xsl:value-of select="Faktura/Podmiot1/DaneIdentyfikacyjne/Nazwa"/>
                </div>
                <div style="margin-bottom: 1px;">
                    <xsl:value-of select="Faktura/Podmiot1/Adres"/>
                </div>
                <div>
                    NIP: <xsl:value-of select="Faktura/Podmiot1/DaneIdentyfikacyjne/NIP"/>
                </div>
            </div>
            <div></div>
            <div name="fakturanr">
                <div style="
                    margin-top: 50px;
                    margin-bottom: 20px;
                    margin-left: 40px;
                    margin-right: 6px;
                ">
                    <xsl:value-of select="Faktura/Fa/P_2"/>
                </div>
            </div>
            <div></div>
            <div>
                <div style="
                    margin-top: 12px;
                    margin-left: 70px;
                    margin-right: 6px;
                ">
                    <xsl:value-of select="Faktura/Fa/P_1M"/>
                </div>
                <div style="
                    margin-top: 17px;
                    margin-bottom: 20px;
                    margin-left: 150px;
                    margin-right: 8px;

                    text-align: right;
                ">
                    <xsl:value-of select="Faktura/Fa/P_1"/>
                </div>
            </div>
        </div>
        <div class="grid2" style="grid-template-rows: 65px; 
                margin-bottom: 6px;">
            <div name="nabywca" style="display: grid; grid-template-columns: 1fr 1fr;">
                <div name="nazwa" style="
                    margin-top: 12px;
                    margin-left: 150px;
                    margin-right: 5px;
                    margin-bottom: 9px;
                    width: 612px;

                    grid-column: 1 / 3;
                ">
                    <xsl:value-of select="Faktura/Podmiot2/DaneIdentyfikacyjne/Nazwa"/>
                </div>
                <div name="adres" style="
                    margin-bottom: 5px;
                    margin-left: 60px;
                    width: 550px;
                ">
                    <xsl:value-of select="Faktura/Podmiot2/Adres"/>
                </div>
                <div name="nip" style="
                    margin-bottom: 5px;
                    margin-left: 30px;
                    width: 120px;
                ">
                    <xsl:value-of select="Faktura/Podmiot2/DaneIdentyfikacyjne/NIP"/>
                </div>
            </div>
        </div>

        <div class="grid2" style="grid-template-rows: 172px; margin-bottom: 3px;">
            <div class="towary" id="towary">
                <div></div><div></div><div></div><div></div><div></div><div></div><div></div><div></div><div></div><div></div><div></div><div></div>
                <xsl:for-each select="Faktura/Fa/FaWiersz">
                    <xsl:variable name="P_11" select="P_9A * P_8B"/>
                    <xsl:variable name="P_11Vat" select="$P_11 * P_12 div 100"/>
                    <div><xsl:value-of select="NrWierszaFa"/></div>
                    <div><xsl:value-of select="P_7"/></div>
                    <div></div>
                    <div style="text-align: center;"><xsl:value-of select="P_8A"/></div>
                    <div style="text-align: right;"><xsl:value-of select="P_8B"/></div>
                    <div style="text-align: right;"><xsl:value-of select="floor(P_9A)"/></div>
                    <div><xsl:value-of select="format-number((P_9A - floor(P_9A)) , '.00')"/></div>
                    <div style="text-align: right;"><xsl:value-of select="floor($P_11)"/></div>
                    <div><xsl:value-of select="format-number(($P_11 - floor($P_11)) , '.00')"/></div>
                    <div style="text-align: center;"><xsl:value-of select="P_12"/>%</div>
                    <div style="text-align: right;"><xsl:value-of select="floor($P_11Vat)"/></div>
                    <div><xsl:value-of select="format-number(($P_11Vat - floor($P_11Vat)) , '.00')"/></div>
                </xsl:for-each>
            </div>

        </div>
        <div class="grid3">
            <xsl:variable name="suma_netto_23">
                <xsl:call-template name="suma-netto">
                    <xsl:with-param name="wiersze" select="/Faktura/Fa/FaWiersz"/>
                    <xsl:with-param name="stawka" select="23"/>
                </xsl:call-template>
            </xsl:variable>
            <xsl:variable name="suma_netto_8">
                <xsl:call-template name="suma-netto">
                    <xsl:with-param name="wiersze" select="/Faktura/Fa/FaWiersz"/>
                    <xsl:with-param name="stawka" select="8"/>
                </xsl:call-template>
            </xsl:variable>
            <xsl:variable name="suma_netto_5">
                <xsl:call-template name="suma-netto">
                    <xsl:with-param name="wiersze" select="/Faktura/Fa/FaWiersz"/>
                    <xsl:with-param name="stawka" select="5"/>
                </xsl:call-template>
            </xsl:variable>
            <xsl:variable name="suma_netto_0">
                <xsl:call-template name="suma-netto">
                    <xsl:with-param name="wiersze" select="/Faktura/Fa/FaWiersz"/>
                    <xsl:with-param name="stawka" select="0"/>
                </xsl:call-template>
            </xsl:variable>
            <xsl:variable name="suma_netto_zw">
                <xsl:call-template name="suma-netto">
                    <xsl:with-param name="wiersze" select="/Faktura/Fa/FaWiersz"/>
                    <xsl:with-param name="stawka" select="''"/>
                </xsl:call-template>
            </xsl:variable>
            <xsl:variable name="suma_vat_23" select="$suma_netto_23 * 0.23"/>
            <xsl:variable name="suma_brutto_23" select="$suma_netto_23 + $suma_vat_23"/>
            <xsl:variable name="suma_vat_8" select="$suma_netto_8 * 0.08"/>
            <xsl:variable name="suma_brutto_8" select="$suma_netto_8 + $suma_vat_8"/>
            <xsl:variable name="suma_vat_5" select="$suma_netto_5 * 0.05"/>
            <xsl:variable name="suma_brutto_5" select="$suma_netto_5 + $suma_vat_5"/>
            <xsl:variable name="suma_vat_0" select="$suma_netto_0 * 0.00"/>
            <xsl:variable name="suma_brutto_0" select="$suma_netto_0 + $suma_vat_0"/>
            <xsl:variable name="suma_vat_zw" select="$suma_netto_zw * 0"/>
            <xsl:variable name="suma_brutto_zw" select="$suma_netto_zw + $suma_vat_zw"/>
            <xsl:variable name="suma_netto" select="$suma_netto_23 + $suma_netto_8 + $suma_netto_5 + $suma_netto_0 + $suma_netto_zw"/>
            <xsl:variable name="suma_vat" select="$suma_vat_23 + $suma_vat_8 + $suma_vat_5 + $suma_vat_0 + $suma_vat_zw"/>
            <xsl:variable name="suma_brutto" select="$suma_brutto_23 + $suma_brutto_8 + $suma_brutto_5 + $suma_brutto_0 + $suma_brutto_zw"/>
            <div>
                <div name="sposobterminzaplaty" style="
                    margin-left: 145px;
                ">
                    <xsl:choose>
                        <xsl:when test="Faktura/Fa/Platnosc/FormaPlatnosci = 1">
                            Gotówka
                        </xsl:when>
                        <xsl:when test="Faktura/Fa/Platnosc/FormaPlatnosci = 2">
                            Karta
                        </xsl:when>
                        <xsl:when test="Faktura/Fa/Platnosc/FormaPlatnosci = 3">
                            Bon
                        </xsl:when>
                        <xsl:when test="Faktura/Fa/Platnosc/FormaPlatnosci = 4">
                            Czek
                        </xsl:when>
                        <xsl:when test="Faktura/Fa/Platnosc/FormaPlatnosci = 5">
                            Kredyt
                        </xsl:when>
                        <xsl:when test="Faktura/Fa/Platnosc/FormaPlatnosci = 6">
                            Przelew
                        </xsl:when>
                        <xsl:when test="Faktura/Fa/Platnosc/FormaPlatnosci = 7">
                            Przelew
                        </xsl:when>
                        <xsl:otherwise>
                            Nieznany sposób płatności
                        </xsl:otherwise>
                    </xsl:choose>
                </div>
                <div name="wbanku" style="
                    margin-top:25px;
                    margin-left: 54px;
                ">
                    -
                </div>
                <div name="nrkonta" style="
                    margin-top:7px;
                    margin-left: 54px;
                ">
                    -
                </div>
                <div name="dozaplatyzl" style="
                    margin-top:20px;
                    margin-left: 70px;
                    display: grid; 
                    grid-template-columns: 80px 17px 40px;
                ">
                    <div style="text-align: right;">
                        <xsl:value-of select="floor($suma_brutto)"/>
                    </div>
                    <div></div>
                    <div style="text-align: right;">
                        <xsl:value-of select="format-number(($suma_brutto - floor($suma_brutto)) , '00')"/>
                    </div>
                </div>
            </div>
            <div></div>
            <div class="podsumowanie">

                <!-- 23% -->
                <div></div>
                <div style="text-align: right;"><xsl:value-of select="floor($suma_netto_23)"/></div>
                <div><xsl:value-of select="format-number(($suma_netto_23 - floor($suma_netto_23)) , '.00')"/></div>
                <div></div>

                <div style="text-align: right;"><xsl:value-of select="floor($suma_vat_23)"/></div>
                <div><xsl:value-of select="format-number(($suma_vat_23 - floor($suma_vat_23)) , '.00')"/></div>
                
                <div style="text-align: right;"><xsl:value-of select="floor($suma_brutto_23)"/></div>
                <div><xsl:value-of select="format-number(($suma_brutto_23 - floor($suma_brutto_23)) , '.00')"/></div>
                <!-- 8% -->
                <div></div>
                <div style="text-align: right;"><xsl:value-of select="floor($suma_netto_8)"/></div>
                <div><xsl:value-of select="format-number(($suma_netto_8 - floor($suma_netto_8)) , '.00')"/></div>
                <div></div>

                <div style="text-align: right;"><xsl:value-of select="floor($suma_vat_8)"/></div>
                <div><xsl:value-of select="format-number(($suma_vat_8 - floor($suma_vat_8)) , '.00')"/></div>

                <div style="text-align: right;"><xsl:value-of select="floor($suma_brutto_8)"/></div>
                <div><xsl:value-of select="format-number(($suma_brutto_8 - floor($suma_brutto_8)) , '.00')"/></div>
                <!-- 5% -->
                <div></div>
                <div style="text-align: right;"><xsl:value-of select="floor($suma_netto_5)"/></div>
                <div><xsl:value-of select="format-number(($suma_netto_5 - floor($suma_netto_5)) , '.00')"/></div>
                <div></div>

                <div style="text-align: right;"><xsl:value-of select="floor($suma_vat_5)"/></div>
                <div><xsl:value-of select="format-number(($suma_vat_5 - floor($suma_vat_5)) , '.00')"/></div>

                <div style="text-align: right;"><xsl:value-of select="floor($suma_brutto_5)"/></div>
                <div><xsl:value-of select="format-number(($suma_brutto_5 - floor($suma_brutto_5)) , '.00')"/></div>
                <!-- 0% -->
                <div></div>
                <div style="text-align: right;"><xsl:value-of select="floor($suma_netto_0)"/></div>
                <div><xsl:value-of select="format-number(($suma_netto_0 - floor($suma_netto_0)) , '.00')"/></div>
                <div></div>
                
                <div style="text-align: right;"></div>
                <div></div>

                <div style="text-align: right;"><xsl:value-of select="floor($suma_brutto_0)"/></div>
                <div><xsl:value-of select="format-number(($suma_brutto_0 - floor($suma_brutto_0)) , '.00')"/></div>
                <!-- zw. -->
                <div></div>
                <div style="text-align: right;"><xsl:value-of select="floor($suma_netto_zw)"/></div>
                <div><xsl:value-of select="format-number(($suma_netto_zw - floor($suma_netto_zw)) , '.00')"/></div>
                <div></div>

                <div style="text-align: right;"></div>
                <div></div>

                <div style="text-align: right;"><xsl:value-of select="floor($suma_brutto_zw)"/></div>
                <div><xsl:value-of select="format-number(($suma_brutto_zw - floor($suma_brutto_zw)) , '.00')"/></div>
                <!-- Razem -->
                <div></div>
                <div style="text-align: right;"><xsl:value-of select="floor($suma_netto)"/></div>
                <div><xsl:value-of select="format-number(($suma_netto - floor($suma_netto)) , '.00')"/></div>
                <div></div>
                
                <div style="text-align: right;"><xsl:value-of select="floor($suma_vat)"/></div>
                <div><xsl:value-of select="format-number(($suma_vat - floor($suma_vat)) , '.00')"/></div>
                
                <div style="text-align: right;"><xsl:value-of select="floor($suma_brutto)"/></div>
                <div><xsl:value-of select="format-number(($suma_brutto - floor($suma_brutto)) , '.00')"/></div>
            </div>
        </div>

        </body>
        </html>
    </xsl:template>

    
</xsl:stylesheet>
