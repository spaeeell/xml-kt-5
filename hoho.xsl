<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:output method="html" encoding="utf-8"/>
    <xsl:template match="/">
        <html>
            <style> table { border-collapse: collapse; width: 500px; font-family: serif; } th, td { border: 1px solid black; padding: 6px; } </style>
            <table>
                <thead>
                    <tr>
                        <th colspan="2">
                            Всего элементов:
                            <xsl:value-of select="count(items/element)"/>
                        </th>
                    </tr>
                    <tr>
                        <th>Тип</th>
                        <th>Наименование</th>
                    </tr>
                </thead>
                <tbody>
                    <xsl:for-each select="items/element">
                        <tr>
                            <xsl:if test="position() mod 2 = 0">
                                <xsl:attribute name="style">background-color: darkgray;</xsl:attribute>
                            </xsl:if>
                            <td>
                                <xsl:value-of select="@name"/>
                            </td>
                            <td>
                                <xsl:value-of select="@value"/>
                            </td>
                        </tr>
                    </xsl:for-each>
                </tbody>
            </table>
        </html>
    </xsl:template>
</xsl:stylesheet>