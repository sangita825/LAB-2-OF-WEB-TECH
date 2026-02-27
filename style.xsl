<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <!-- Output HTML -->
    <xsl:output method="html" indent="yes" />

    <xsl:template match="/">
        <html>
            <head>
                <title>
                    <xsl:value-of select="portal/title"/>
                </title>
                <style>
                    body { font-family: Arial, sans-serif; padding: 20px; }
                    h1 { color: darkblue; }
                    h2 { color: darkred; margin-top: 20px; }
                    ul { list-style-type: square; }
                    li { margin: 5px 0; font-weight: bold; }
                </style>
            </head>
            <body>
                <h1><xsl:value-of select="portal/title"/></h1>

                <!-- Loop through categories -->
                <xsl:for-each select="portal/category">
                    <h2><xsl:value-of select="@name"/></h2>
                    <ul>
                        <xsl:for-each select="item">
                            <li>
                                <span style="color: { @color };">
                                    <xsl:value-of select="."/>
                                </span>
                            </li>
                        </xsl:for-each>
                    </ul>
                </xsl:for-each>
            </body>
        </html>
    </xsl:template>

</xsl:stylesheet>