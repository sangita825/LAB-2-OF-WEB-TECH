<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
      xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:template match="/">
        <html>
            <head>
                <title>Product List</title>
                <style>
                    table {
                        border-collapse: collapse;
                        width: 70%;
                        font-family: Arial;
                    }
                    th, td {
                        border: 2px solid black;
                        padding: 8px;
                        text-align: center;
                    }
                    th {
                        background-color: #dddddd;
                    }
                </style>
            </head>
            <body>
                <h2>Product Details</h2>
                <table>
                    <tr>
                        <th>Product Name</th>
                        <th>Category</th>
                        <th>Price</th>
                        <th>Quantity</th>
                    </tr>

                    <xsl:for-each select="products/product">
                        <tr>
                            <td><xsl:value-of select="productname"/></td>
                            <td><xsl:value-of select="category"/></td>
                            <td><xsl:value-of select="price"/></td>
                            <td><xsl:value-of select="quantity"/></td>
                        </tr>
                    </xsl:for-each>

                </table>
            </body>
        </html>
    </xsl:template>

</xsl:stylesheet>