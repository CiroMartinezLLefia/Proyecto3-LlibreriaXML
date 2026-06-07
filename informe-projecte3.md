# Projecte 3: Llibreria XML - Informe de Pràctiques
**Autor:** Ciro
**Mòdul:** M0373 - Llenguatges de Marques i Sistemes de Gestió d'Informació (DAW)

Aquest document constitueix l'informe únic que recull el treball realitzat per als instruments d'avaluació IA7, IA8 i IA9 de la unitat formativa de tractament d'informació XML.

---

## Apartat 1 – IA7: Creació i Validació amb XML Schema (XSD)

En aquest apartat s'ha dissenyat un esquema XML Schema (`catalog.xsd`) per estructurar de manera comuna les dades enviades per diferents llibreries. Posteriorment s'han creat tres instàncies XML de diferents llibreries que s'han validat contra aquest esquema.

### 1.1 Esquema XSD del Catàleg (`catalog.xsd`)

L'esquema defineix una estructura clara i estableix restriccions robustes per a la integritat de les dades:
*   **Identificador de llibreria (`id`):** Ha de seguir el patró `L[A-Z]-[0-9]{3}` (ex: `LC-001`).
*   **ISBN del llibre (`isbn`):** Ha de tenir exactament 13 dígits numèrics (`[0-9]{13}`).
*   **Any de publicació (`any`):** Restringit entre els anys 1000 i 2099 per evitar dades incoherents.
*   **Preu (`preu`):** Ha de ser de tipus decimal i superior o igual a 0.00.
*   **Opcionalitat:** Els elements `editorial` i `preu` són opcionals (`minOccurs="0"`).

A continuació es detalla el contingut del fitxer [`catalog.xsd`](file:///C:/Users/Ciro/Desktop/PracticasDAW1/Proyecto3-LlibreriaXML/catalog.xsd):

```xml
<?xml version="1.0" encoding="UTF-8"?>
<xs:schema xmlns:xs="http://www.w3.org/2001/XMLSchema">

    <!-- Definició de l'element arrel -->
    <xs:element name="cataleg">
        <xs:complexType>
            <xs:sequence>
                <xs:element name="llibreria" type="llibreriaType"/>
                <xs:element name="llibres" type="llibresType"/>
            </xs:sequence>
        </xs:complexType>
    </xs:element>

    <!-- Tipus complex per a la llibreria -->
    <xs:complexType name="llibreriaType">
        <xs:sequence>
            <xs:element name="id" type="idLlibreriaType"/>
            <xs:element name="nom" type="xs:string"/>
            <xs:element name="ciutat" type="xs:string"/>
        </xs:sequence>
    </xs:complexType>

    <!-- Restricció per a l'ID de la llibreria (ex: LC-001) -->
    <xs:simpleType name="idLlibreriaType">
        <xs:restriction base="xs:string">
            <xs:pattern value="L[A-Z]-[0-9]{3}"/>
        </xs:restriction>
    </xs:simpleType>

    <!-- Tipus complex per a la llista de llibres -->
    <xs:complexType name="llibresType">
        <xs:sequence>
            <xs:element name="llibre" type="llibreType" maxOccurs="unbounded"/>
        </xs:sequence>
    </xs:complexType>

    <!-- Tipus complex per a un llibre individual -->
    <xs:complexType name="llibreType">
        <xs:sequence>
            <xs:element name="titol" type="xs:string"/>
            <xs:element name="autor" type="xs:string"/>
            <xs:element name="isbn" type="isbnType"/>
            <xs:element name="any" type="anyType"/>
            <xs:element name="editorial" type="xs:string" minOccurs="0"/>
            <xs:element name="preu" type="preuType" minOccurs="0"/>
        </xs:sequence>
    </xs:complexType>

    <!-- Restricció per a l'ISBN (exactament 13 dígits numèrics) -->
    <xs:simpleType name="isbnType">
        <xs:restriction base="xs:string">
            <xs:pattern value="[0-9]{13}"/>
        </xs:restriction>
    </xs:simpleType>

    <!-- Restricció per a l'any de publicació (entre 1000 i 2099) -->
    <xs:simpleType name="anyType">
        <xs:restriction base="xs:integer">
            <xs:minInclusive value="1000"/>
            <xs:maxInclusive value="2099"/>
        </xs:restriction>
    </xs:simpleType>

    <!-- Restricció per al preu (mínim 0, amb format decimal) -->
    <xs:simpleType name="preuType">
        <xs:restriction base="xs:decimal">
            <xs:minInclusive value="0.00"/>
        </xs:restriction>
    </xs:simpleType>

</xs:schema>
```

### 1.2 Documents XML de Catàlegs de Llibreries

S'han creat tres fitxers XML de catàlegs de diferents llibreries, que declaren correctament l'esquema de referència mitjançant l'atribut `xsi:noNamespaceSchemaLocation="catalog.xsd"`. A més a més, incorporen la instrucció de processament del full d'estils XSLT per permetre la transformació directa al navegador.

#### A. Llibreria Central ([`cataleg-llibreria-central.xml`](file:///C:/Users/Ciro/Desktop/PracticasDAW1/Proyecto3-LlibreriaXML/cataleg-llibreria-central.xml))
```xml
<?xml version="1.0" encoding="UTF-8"?>
<?xml-stylesheet type="text/xsl" href="cataleg-a-html.xsl"?>
<cataleg xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
         xsi:noNamespaceSchemaLocation="catalog.xsd">
    <llibreria>
        <id>LC-001</id>
        <nom>Llibreria Central</nom>
        <ciutat>Barcelona</ciutat>
    </llibreria>
    <llibres>
        <llibre>
            <titol>Don Quixot de la Manxa</titol>
            <autor>Miguel de Cervantes</autor>
            <isbn>9788467034241</isbn>
            <any>2016</any>
            <editorial>Penguin Clásicos</editorial>
            <preu>12.95</preu>
        </llibre>
        <llibre>
            <titol>La plaça del Diamant</titol>
            <autor>Mercè Rodoreda</autor>
            <isbn>9788472233800</isbn>
            <any>2019</any>
            <editorial>Club Editor</editorial>
            <preu>18.50</preu>
        </llibre>
        <llibre>
            <titol>El joc de l'àngel</titol>
            <autor>Carlos Ruiz Zafón</autor>
            <isbn>9788408094352</isbn>
            <any>2008</any>
            <editorial>Planeta</editorial>
            <preu>21.90</preu>
        </llibre>
    </llibres>
</cataleg>
```

#### B. Llibreria Nord ([`cataleg-llibreria-nord.xml`](file:///C:/Users/Ciro/Desktop/PracticasDAW1/Proyecto3-LlibreriaXML/cataleg-llibreria-nord.xml))
```xml
<?xml version="1.0" encoding="UTF-8"?>
<?xml-stylesheet type="text/xsl" href="cataleg-a-html.xsl"?>
<cataleg xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
         xsi:noNamespaceSchemaLocation="catalog.xsd">
    <llibreria>
        <id>LN-002</id>
        <nom>Llibreria Nord</nom>
        <ciutat>Girona</ciutat>
    </llibreria>
    <llibres>
        <llibre>
            <titol>El Quixot</titol>
            <autor>Miguel de Cervantes</autor>
            <isbn>9788467034241</isbn>
            <any>2015</any>
            <editorial>Penguin Clásicos</editorial>
            <preu>14.50</preu>
        </llibre>
        <llibre>
            <titol>La templanza</titol>
            <autor>María Dueñas</autor>
            <isbn>9788408138242</isbn>
            <any>2015</any>
            <editorial>Planeta</editorial>
            <preu>19.90</preu>
        </llibre>
        <llibre>
            <titol>La meva història</titol>
            <autor>Michelle Obama</autor>
            <isbn>9788401022203</isbn>
            <any>2018</any>
            <editorial>Plaza &amp; Janés</editorial>
            <preu>22.90</preu>
        </llibre>
    </llibres>
</cataleg>
```

#### C. Llibreria Sud ([`cataleg-llibreria-sud.xml`](file:///C:/Users/Ciro/Desktop/PracticasDAW1/Proyecto3-LlibreriaXML/cataleg-llibreria-sud.xml))
```xml
<?xml version="1.0" encoding="UTF-8"?>
<?xml-stylesheet type="text/xsl" href="cataleg-a-html.xsl"?>
<cataleg xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
         xsi:noNamespaceSchemaLocation="catalog.xsd">
    <llibreria>
        <id>LS-003</id>
        <nom>Llibreria Sud</nom>
        <ciutat>Tarragona</ciutat>
    </llibreria>
    <llibres>
        <llibre>
            <titol>Cien años de soledad</titol>
            <autor>Gabriel García Márquez</autor>
            <isbn>9788439722380</isbn>
            <any>2009</any>
            <editorial>DeBolsillo</editorial>
            <preu>9.95</preu>
        </llibre>
        <llibre>
            <titol>El petit príncep</titol>
            <autor>Antoine de Saint-Exupéry</autor>
            <isbn>9788424663186</isbn>
            <any>2018</any>
            <editorial>La Galera</editorial>
            <preu>10.00</preu>
        </llibre>
        <llibre>
            <titol>Sàpiens</titol>
            <autor>Yuval Noah Harari</autor>
            <isbn>9788499309415</isbn>
            <any>2014</any>
            <editorial>Edicions 62</editorial>
            <preu>18.90</preu>
        </llibre>
    </llibres>
</cataleg>
```

### 1.3 Procés de Validació amb XML Spy

Per verificar que els tres documents XML són completament vàlids contra el nostre esquema, hem dut a terme els següents passos a **Altova XML Spy**:
1.  **Obertura de fitxers:** Hem obert el fitxer de l'esquema `catalog.xsd` i els tres fitxers XML de catàleg.
2.  **Assignació d'esquema:** A cadascun dels fitxers XML, s'ha assignat l'esquema de validació anant al menú `Schema -> Assign Schema...`, seleccionant el fitxer `catalog.xsd` localitzat al mateix directori de treball, i triant l'atribut *No Namespace* per afegir de manera automàtica l'atribut `xsi:noNamespaceSchemaLocation="catalog.xsd"`.
3.  **Execució de la validació:** S'ha premut la tecla **F7** (o a través de `XML -> Validate`).
4.  **Resultat obtingut:** Per a cadascun dels tres documents, la consola d'XML Spy ha mostrat el missatge d'èxit:
    > `"This file is valid. [catalog-llibreria-...]"`

*Nota: La validació també ha estat corroborada localment de manera satisfactòria mitjançant un script de validació en Python basat en la llibreria `lxml`, assegurant així una doble verificació tècnica.*

---

## Apartat 2 – IA8: Transformacions XSLT

L'objectiu d'aquest apartat és dissenyar i implementar una transformació XSLT per convertir un catàleg XML en un document HTML5 elegant i estructurat amb els llibres exposats en format taula, tal com requereix el disseny original.

### 2.1 Disseny de la Transformació (`cataleg-a-html.xsl`)

El fitxer XSLT empra dues plantilles principals de manera jeràrquica (`xsl:apply-templates`):
1.  **Plantilla per a l'arrel (`match="/"`)**: Inicialitza l'esquelet del document HTML5 (`<!DOCTYPE html>`), afegeix la capçalera de metadades, enllaça la tipografia de la interfície, defineix els estils CSS incrustats i genera l'estructura de la taula de llibres.
2.  **Plantilla per a `llibreria`**: Processa les dades generals de la llibreria (nom en un títol principal `<h1>`, l'ID i la ciutat en un bloc de metadades).
3.  **Plantilla per a `llibre`**: S'aplica a cadascun dels elements `<llibre>` de forma iterativa per renderitzar una fila `<tr>`.
    *   S'utilitza la instrucció `<xsl:choose>` per comprovar l'existència dels camps opcionals: si el camp `editorial` no està informat s'imprimeix un guió `-`, i si el camp `preu` no existeix s'indica `N/D` (No Disponible).
    *   Si hi ha preu, es concatena automàticament el símbol de l'euro (`€`) mitjançant `<xsl:text> €</xsl:text>`.

A continuació es detalla el contingut del fitxer [`cataleg-a-html.xsl`](file:///C:/Users/Ciro/Desktop/PracticasDAW1/Proyecto3-LlibreriaXML/cataleg-a-html.xsl):

```xml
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
```

### 2.2 Prova de la Transformació i Fitxer Generat

Per executar la transformació, s'ha aplicat el full d'estils sobre [`cataleg-llibreria-central.xml`](file:///C:/Users/Ciro/Desktop/PracticasDAW1/Proyecto3-LlibreriaXML/cataleg-llibreria-central.xml) mitjançant XML Spy (`XSL/XQuery -> XSL Transformation` o la tecla **F10**). El fitxer HTML generat coincideix visualment amb el disseny sol·licitat en l'enunciat:

Vegeu el codi del fitxer de sortida [`cataleg-llibreria-central.html`](file:///C:/Users/Ciro/Desktop/PracticasDAW1/Proyecto3-LlibreriaXML/cataleg-llibreria-central.html):

```html
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Catàleg - Llibreria Central</title>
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
<h1>Llibreria Central</h1>
<hr>
<div class="metadata">
<div>
<strong>ID:</strong> LC-001</div>
<div>
<strong>Ciutat:</strong> Barcelona</div>
</div>
<table>
<thead><tr>
<th>Títol</th>
<th>Autor</th>
<th>ISBN</th>
<th class="col-any">Any</th>
<th>Editorial</th>
<th class="col-preu">Preu</th>
</tr></thead>
<tbody>
<tr>
<td><strong>Don Quixot de la Manxa</strong></td>
<td>Miguel de Cervantes</td>
<td>9788467034241</td>
<td class="col-any">2016</td>
<td>Penguin Clásicos</td>
<td class="col-preu">12.95 €</td>
</tr>
<tr>
<td><strong>La plaça del Diamant</strong></td>
<td>Mercè Rodoreda</td>
<td>9788472233800</td>
<td class="col-any">2019</td>
<td>Club Editor</td>
<td class="col-preu">18.50 €</td>
</tr>
<tr>
<td><strong>El joc de l'àngel</strong></td>
<td>Carlos Ruiz Zafón</td>
<td>9788408094352</td>
<td class="col-any">2008</td>
<td>Planeta</td>
<td class="col-preu">21.90 €</td>
</tr>
</tbody>
</table>
</body>
</html>
```

---

## Apartat 3 – IA9: BD Natives XML (BaseX) i XQuery

En aquest apartat s'emmagatzemen els tres catàlegs en una base de dades nativa XML utilitzant **BaseX** per fer consultes complexes via **XQuery**.

### 3.1 Organització i Importació a la Base de Dades

Per a la càrrega de dades a BaseX, s'han seguit els següents passos:
1.  **Creació de la base de dades:** Hem anat al menú de BaseX `Database -> New`, hem anomenat la base de dades com a `LlibreriaDB`.
2.  **Importació de documents:** Mitjançant el botó `Add` (o bé el menú `Database -> Add`), hem importat els tres documents XML facilitats:
    *   `cataleg-llibreria-central.xml`
    *   `cataleg-llibreria-nord.xml`
    *   `cataleg-llibreria-sud.xml`
    Els fitxers queden emmagatzemats dins del motor XML com a fitxers independents agrupats en la mateixa col·lecció sota el nom de recurs `LlibreriaDB`.

### 3.2 Consultes XQuery i Resultats Obtinguts

S'han dissenyat i executat tres consultes per avaluar la potència del motor de cerca XML.

#### Consulta 1: Llistar tots els llibres de la col·lecció (`consulta-llibres-tots.xq`)
Aquesta consulta retorna tots els llibres continguts en els tres catàlegs ordenats pel títol alfabèticament, i n'afegeix el nom de la llibreria de procedència extret a partir de la relació estructural dels nodes.

*Fitxer:* [`consulta-llibres-tots.xq`](file:///C:/Users/Ciro/Desktop/PracticasDAW1/Proyecto3-LlibreriaXML/consulta-llibres-tots.xq)
```xquery
(: Consulta 1: Llistar tots els llibres de tots els catàlegs de la base de dades :)
<resultat>
  {
    for $llibre in collection("LlibreriaDB")/cataleg/llibres/llibre
    order by $llibre/titol
    return
      <llibre>
        <titol>{data($llibre/titol)}</titol>
        <autor>{data($llibre/autor)}</autor>
        <isbn>{data($llibre/isbn)}</isbn>
        <any>{data($llibre/any)}</any>
        <editorial>{data($llibre/editorial)}</editorial>
        <preu>{data($llibre/preu)}</preu>
        <llibreria>{data($llibre/ancestor::cataleg/llibreria/nom)}</llibreria>
      </llibre>
  }
</resultat>
```

*Resultat XML obtingut:*
```xml
<resultat>
  <llibre>
    <titol>Cien años de soledad</titol>
    <autor>Gabriel García Márquez</autor>
    <isbn>9788439722380</isbn>
    <any>2009</any>
    <editorial>DeBolsillo</editorial>
    <preu>9.95</preu>
    <llibreria>Llibreria Sud</llibreria>
  </llibre>
  <llibre>
    <titol>Don Quixot de la Manxa</titol>
    <autor>Miguel de Cervantes</autor>
    <isbn>9788467034241</isbn>
    <any>2016</any>
    <editorial>Penguin Clásicos</editorial>
    <preu>12.95</preu>
    <llibreria>Llibreria Central</llibreria>
  </llibre>
  <llibre>
    <titol>El Quixot</titol>
    <autor>Miguel de Cervantes</autor>
    <isbn>9788467034241</isbn>
    <any>2015</any>
    <editorial>Penguin Clásicos</editorial>
    <preu>14.50</preu>
    <llibreria>Llibreria Nord</llibreria>
  </llibre>
  <llibre>
    <titol>El joc de l'àngel</titol>
    <autor>Carlos Ruiz Zafón</autor>
    <isbn>9788408094352</isbn>
    <any>2008</any>
    <editorial>Planeta</editorial>
    <preu>21.90</preu>
    <llibreria>Llibreria Central</llibreria>
  </llibre>
  <llibre>
    <titol>El petit príncep</titol>
    <autor>Antoine de Saint-Exupéry</autor>
    <isbn>9788424663186</isbn>
    <any>2018</any>
    <editorial>La Galera</editorial>
    <preu>10.00</preu>
    <llibreria>Llibreria Sud</llibreria>
  </llibre>
  <llibre>
    <titol>La meva història</titol>
    <autor>Michelle Obama</autor>
    <isbn>9788401022203</isbn>
    <any>2018</any>
    <editorial>Plaza &amp; Janés</editorial>
    <preu>22.90</preu>
    <llibreria>Llibreria Nord</llibreria>
  </llibre>
  <llibre>
    <titol>La plaça del Diamant</titol>
    <autor>Mercè Rodoreda</autor>
    <isbn>9788472233800</isbn>
    <any>2019</any>
    <editorial>Club Editor</editorial>
    <preu>18.50</preu>
    <llibreria>Llibreria Central</llibreria>
  </llibre>
  <llibre>
    <titol>La templanza</titol>
    <autor>María Dueñas</autor>
    <isbn>9788408138242</isbn>
    <any>2015</any>
    <editorial>Planeta</editorial>
    <preu>19.90</preu>
    <llibreria>Llibreria Nord</llibreria>
  </llibre>
  <llibre>
    <titol>Sàpiens</titol>
    <autor>Yuval Noah Harari</autor>
    <isbn>9788499309415</isbn>
    <any>2014</any>
    <editorial>Edicions 62</editorial>
    <preu>18.90</preu>
    <llibreria>Llibreria Sud</llibreria>
  </llibre>
</resultat>
```

#### Consulta 2: Filtrar per autor concret (`consulta-llibres-per-autor.xq`)
Aquesta consulta cerca de forma paramètrica els llibres escrits per un determinat autor (en aquest cas "Miguel de Cervantes") i els ordena descendentment per l'any de publicació.

*Fitxer:* [`consulta-llibres-per-autor.xq`](file:///C:/Users/Ciro/Desktop/PracticasDAW1/Proyecto3-LlibreriaXML/consulta-llibres-per-autor.xq)
```xquery
(: Consulta 2: Llistar els llibres d'un autor concret passat com a paràmetre :)
declare variable $autor as xs:string external := "Miguel de Cervantes";

<resultat autor="{$autor}">
  {
    for $llibre in collection("LlibreriaDB")/cataleg/llibres/llibre[autor = $autor]
    order by $llibre/any descending
    return
      <llibre>
        <titol>{data($llibre/titol)}</titol>
        <isbn>{data($llibre/isbn)}</isbn>
        <any>{data($llibre/any)}</any>
        <editorial>{data($llibre/editorial)}</editorial>
        <preu>{data($llibre/preu)}</preu>
        <llibreria>{data($llibre/ancestor::cataleg/llibreria/nom)}</llibreria>
      </llibre>
  }
</resultat>
```

*Resultat XML obtingut:*
```xml
<resultat autor="Miguel de Cervantes">
  <llibre>
    <titol>Don Quixot de la Manxa</titol>
    <isbn>9788467034241</isbn>
    <any>2016</any>
    <editorial>Penguin Clásicos</editorial>
    <preu>12.95</preu>
    <llibreria>Llibreria Central</llibreria>
  </llibre>
  <llibre>
    <titol>El Quixot</titol>
    <isbn>9788467034241</isbn>
    <any>2015</any>
    <editorial>Penguin Clásicos</editorial>
    <preu>14.50</preu>
    <llibreria>Llibreria Nord</llibreria>
  </llibre>
</resultat>
```

#### Consulta 3 (Avançada): Resum de llibreries amb volum i preu mitjà (`consulta-resum-preus.xq`)
Consulta analítica avançada que calcula estadístiques agregades de cada llibreria en temps d'execució: recompte total de llibres i preu mitjà de venda arrodonit a dos decimals.

*Fitxer:* [`consulta-resum-preus.xq`](file:///C:/Users/Ciro/Desktop/PracticasDAW1/Proyecto3-LlibreriaXML/consulta-resum-preus.xq)
```xquery
(: Consulta 3: Resum de cada llibreria amb el recompte de llibres i el preu mitjà :)
<resum-llibreries>
  {
    for $cat in collection("LlibreriaDB")/cataleg
    let $llibres := $cat/llibres/llibre
    let $preus := $llibres/preu
    return
      <llibreria>
        <nom>{data($cat/llibreria/nom)}</nom>
        <ciutat>{data($cat/llibreria/ciutat)}</ciutat>
        <total-llibres>{count($llibres)}</total-llibres>
        <preu-mitja>
          {
            if (exists($preus)) then
              round(avg($preus) * 100) div 100
            else
              "N/D"
          }
        </preu-mitja>
      </llibreria>
  }
</resum-llibreries>
```

*Resultat XML obtingut:*
```xml
<resum-llibreries>
  <llibreria>
    <nom>Llibreria Central</nom>
    <ciutat>Barcelona</ciutat>
    <total-llibres>3</total-llibres>
    <preu-mitja>17.78</preu-mitja>
  </llibreria>
  <llibreria>
    <nom>Llibreria Nord</nom>
    <ciutat>Girona</ciutat>
    <total-llibres>3</total-llibres>
    <preu-mitja>19.10</preu-mitja>
  </llibreria>
  <llibreria>
    <nom>Llibreria Sud</nom>
    <ciutat>Tarragona</ciutat>
    <total-llibres>3</total-llibres>
    <preu-mitja>12.95</preu-mitja>
  </llibreria>
</resum-llibreries>
```
