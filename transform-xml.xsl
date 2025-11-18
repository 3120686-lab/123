<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
                xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="xml" encoding="UTF-8" indent="yes"/>

    <xsl:template match="/">
        <zoo>
            <xsl:for-each select="animals/animal">
                <animalCard id="{@id}">
                    <mainInfo>
                        <name><xsl:value-of select="name"/></name>
                        <latinName><xsl:value-of select="latinName"/></latinName>
                    </mainInfo>

                    <biology>
                        <clazz><xsl:value-of select="classification/clazz"/></clazz>
                        <order><xsl:value-of select="classification/order"/></order>
                        <family><xsl:value-of select="classification/family"/></family>
                        <diet><xsl:value-of select="diet"/></diet>
                    </biology>

                    <environment>
                        <habitat><xsl:value-of select="habitat"/></habitat>
                        <lifespan><xsl:value-of select="lifespan"/></lifespan>
                        <dangerLevel><xsl:value-of select="dangerLevel"/></dangerLevel>
                    </environment>
                </animalCard>
            </xsl:for-each>
        </zoo>
    </xsl:template>
</xsl:stylesheet>
