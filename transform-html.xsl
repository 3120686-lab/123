<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
                xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <xsl:template match="/">
        <html>
            <head>
                <meta charset="UTF-8"/>
                <title>Каталог животных</title>
            </head>
            <body>
                <h2>Каталог животных</h2>

                <table border="1" cellpadding="5" cellspacing="0">
                    <tr bgcolor="#9acd32">
                        <th>ID</th>
                        <th>Название</th>
                        <th>Латинское название</th>
                        <th>Класс</th>
                        <th>Отряд</th>
                        <th>Семейство</th>
                        <th>Тип питания</th>
                        <th>Среда обитания</th>
                        <th>Срок жизни (лет)</th>
                        <th>Опасность</th>
                    </tr>

                    <xsl:for-each select="animals/animal">
                        <!-- сортировка: сначала по классу, потом по названию -->
                        <xsl:sort select="classification/clazz" data-type="text" order="ascending"/>
                        <xsl:sort select="name" data-type="text" order="ascending"/>

                        <tr>
                            <td><xsl:value-of select="@id"/></td>
                            <td><xsl:value-of select="name"/></td>
                            <td><xsl:value-of select="latinName"/></td>
                            <td><xsl:value-of select="classification/clazz"/></td>
                            <td><xsl:value-of select="classification/order"/></td>
                            <td><xsl:value-of select="classification/family"/></td>
                            <td><xsl:value-of select="diet"/></td>
                            <td><xsl:value-of select="habitat"/></td>
                            <td><xsl:value-of select="lifespan"/></td>
                            <td>
                                <xsl:choose>
                                    <xsl:when test="dangerLevel = 'Высокая'">
                                        <span style="font-weight:bold; color:red;">
                                            <xsl:value-of select="dangerLevel"/>
                                        </span>
                                    </xsl:when>
                                    <xsl:otherwise>
                                        <xsl:value-of select="dangerLevel"/>
                                    </xsl:otherwise>
                                </xsl:choose>
                            </td>
                        </tr>
                    </xsl:for-each>
                </table>
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>
