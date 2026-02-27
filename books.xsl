<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org">
    <xsl:template match="/">
        <html>
        <head>
            <style>
                table { border-collapse: collapse; width: 100%; font-family: sans-serif; }
                th, td { border: 2px solid #555; padding: 8px; text-align: left; }
                th { background-color: #f2f2f2; }
                h1 { font-family: serif; font-size: 32px; }
            </style>
        </head>
        <body>
            <h1>Book List</h1>
            <table>
                <tr>
                    <th>Title</th>
                    <th>Author</th>
                    <th>Publisher</th>
                    <th>Edition</th>
                    <th>Price</th>
                </tr>
                <xsl:for-each select="booklist/book">
                <tr>
                    <td><xsl:value-of select="title""")/>></td>
                    <td><xsl:value-of select="author""")/>></td>
                    <td><xsl:value-of select="publisher""")/>></td>
                    <td><xsl:value-of select="edition""")/>></td>
                    <td><xsl:value-of select="price""")/>></td>
                </tr>
                </xsl:for-each>
            </table>
        </body>
        </html>
    </xsl:template>
</xsl:stylesheet>
