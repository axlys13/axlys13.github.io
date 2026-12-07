<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <xsl:template match="/">
        <html lang="pl">
            <head>
                <meta charset="UTF-8"/>
                <title>Faktura</title>

                <style>
                
                </style>
            </head>

            <body>
                <h1>Faktura VAT</h1>

                <h2>Numer faktury:</h2>
                <p>
                    <xsl:value-of select="Faktura/Fa/P_2"/>
                </p>

                <h2>Data wystawienia:</h2>
                <p>
                    <xsl:value-of select="Faktura/Fa/P_1"/>
                </p>

                <h2>Sprzedawca:</h2>
                <p>
                    
                </p>
                <p>
                    <xsl:value-of select="Faktura/Podmiot1/Adres"/>
                </p>
                <p>
                    NIP:
                    <xsl:value-of select="Faktura/Podmiot1/DaneIdentyfikacyjne/NIP"/>
                </p>

                <h2>Nabywca:</h2>
                <p>
                    <xsl:value-of select="Faktura/Podmiot1/DaneIdentyfikacyjne/Nazwa"/>
                </p>
                <p>
                    <xsl:value-of select="Faktura/Podmiot1/Adres"/>
                </p>
                <p>
                    NIP:
                    <xsl:value-of select="Faktura/Podmiot1/DaneIdentyfikacyjne/NIP"/>
                </p>

                <h2>Pozycje faktury:</h2>

                <table border="1">
                    <tr>
                        <th>L.P.</th>
                        <th>Nazwa towaru</th>
                        <th>Cena jednostkowa netto</th>
                        <th>Ilość</th>
                        <th>Miara</th>
                        <th>Stawka podatku</th>
                        <th>Wartość sprzedaży netto</th>
                        <th>Wartość sprzedaży vat</th>
                        <th>Wartość sprzedaży brutto</th>
                    </tr>

                    <xsl:for-each select="Faktura/Fa/FaWiersz">
                        <tr>
                            <td>
                                <xsl:value-of select="NrWierszaFa"/>
                            </td>
                            <td>
                                <xsl:value-of select="P_7"/>
                            </td>
                            <td>
                                <xsl:value-of select="P_9A"/>
                            </td>
                            <td>
                                <xsl:value-of select="P_8B"/>
                            </td>
                            <td>
                                <xsl:value-of select="P_8A"/>
                            </td>
                            <td>
                                <xsl:value-of select="P_12"/>%
                            </td>
                                <xsl:variable name="P_11" select="P_9A * P_8B"/>
                            <td>
                                
                                <xsl:value-of select="format-number($P_11, '0.00')"/>
                            </td>
                            <xsl:variable name="P_11Vat" select="$P_11 * P_12 div 100"/>
                            <td>
                                <xsl:value-of select="format-number($P_11Vat, '0.00')"/>
                            </td>
                            <xsl:variable name="P_11A" select="$P_11 + $P_11Vat"/>
                            <td>
                                <xsl:value-of select="format-number($P_11A, '0.00')"/>
                            </td>

                        </tr>
                    </xsl:for-each>
                </table>

                <h2>Płatność:</h2>
                <p>
                    Sposób:
                    <xsl:value-of select="faktura/sposob_platnosci"/>
                </p>
                <p>
                    Termin:
                    <xsl:value-of select="faktura/termin_platnosci"/>
                </p>

            </body>
        </html>
    </xsl:template>

</xsl:stylesheet>
