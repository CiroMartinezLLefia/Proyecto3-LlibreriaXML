<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <!-- Indicació que la sortida serà HTML -->
    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <!-- Plantilla arrel -->
    <xsl:template match="/">
        <xsl:text disable-output-escaping="yes">&lt;!DOCTYPE html&gt;</xsl:text>
        <html>
            <head>
                <meta charset="UTF-8"/>
                <title>Catàleg - <xsl:value-of select="cataleg/llibreria/nom"/></title>
                <style>
                    body {
                        font-family: 'Segoe UI', -apple-system, BlinkMacSystemFont, Roboto, Helvetica, Arial, sans-serif;
                        margin: 40px auto;
                        max-width: 1000px;
                        color: #333;
                        background-color: #ffffff;
                        padding: 0 20px;
                    }
                    h1 {
                        font-size: 36px;
                        margin-bottom: 5px;
                        color: #212529;
                        font-weight: 700;
                    }
                    hr {
                        border: 0;
                        height: 2px;
                        background-color: #333333;
                        margin-top: 10px;
                        margin-bottom: 20px;
                    }
                    .metadata {
                        font-size: 15px;
                        color: #555555;
                        margin-bottom: 30px;
                        line-height: 1.6;
                    }
                    .metadata div {
                        margin-bottom: 5px;
                    }
                    table {
                        width: 100%;
                        border-collapse: collapse;
                        margin-top: 20px;
                        font-size: 14px;
                    }
                    th, td {
                        border: 1px solid #cccccc;
                        padding: 10px 15px;
                        text-align: left;
                        vertical-align: middle;
                    }
                    th {
                        background-color: #e9ecef;
                        color: #000000;
                        font-weight: bold;
                    }
                    tr:hover {
                        background-color: #f8f9fa;
                    }
                    .col-preu {
                        text-align: right;
                    }
                    .col-any {
                        text-align: left;
                    }
                </style>
            </head>
            <body>
                <!-- Processament de les dades de la llibreria -->
                <xsl:apply-templates select="cataleg/llibreria"/>

                <!-- Taula de llibres -->
                <table>
                    <thead>
                        <tr>
                            <th>Títol</th>
                            <th>Autor</th>
                            <th>ISBN</th>
                            <th class="col-any">Any</th>
                            <th>Editorial</th>
                            <th class="col-preu">Preu</th>
                        </tr>
                    </thead>
                    <tbody>
                        <!-- Recorrem tots els llibres utilitzant apply-templates -->
                        <xsl:apply-templates select="cataleg/llibres/llibre"/>
                    </tbody>
                </table>
            </body>
        </html>
    </xsl:template>

    <!-- Plantilla per a les dades de la llibreria -->
    <xsl:template match="llibreria">
        <h1><xsl:value-of select="nom"/></h1>
        <hr/>
        <div class="metadata">
            <div><strong>ID:</strong><xsl:text> </xsl:text><xsl:value-of select="id"/></div>
            <div><strong>Ciutat:</strong><xsl:text> </xsl:text><xsl:value-of select="ciutat"/></div>
        </div>
    </xsl:template>

    <!-- Plantilla per a cada llibre -->
    <xsl:template match="llibre">
        <tr>
            <td><strong><xsl:value-of select="titol"/></strong></td>
            <td><xsl:value-of select="autor"/></td>
            <td><xsl:value-of select="isbn"/></td>
            <td class="col-any"><xsl:value-of select="any"/></td>
            <td>
                <xsl:choose>
                    <xsl:when test="editorial">
                        <xsl:value-of select="editorial"/>
                    </xsl:when>
                    <xsl:otherwise>-</xsl:otherwise>
                </xsl:choose>
            </td>
            <td class="col-preu">
                <xsl:choose>
                    <xsl:when test="preu">
                        <xsl:value-of select="preu"/>
                        <xsl:text> €</xsl:text>
                    </xsl:when>
                    <xsl:otherwise>N/D</xsl:otherwise>
                </xsl:choose>
            </td>
        </tr>
    </xsl:template>

</xsl:stylesheet>
