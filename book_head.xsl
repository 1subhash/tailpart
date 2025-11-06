<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:output method="html" indent="yes" />

<xsl:template match="/">
<html>
<head>
    <title><xsl:value-of select="book_head/main_title"/></title>
    <style>
        body {
            font-family: "Georgia", serif;
            background: #f9fafc;
            color: #222;
            margin: 50px auto;
            max-width: 900px;
            line-height: 1.6;
        }
        h1 { 
            color: #1a3d5d; 
            text-transform: uppercase; 
            border-bottom: 2px solid #ccc; 
            padding-bottom: 10px;
        }
        h2 { color: #3a5f84; margin-top: 20px; }
        h3 { color: #444; }
        .meta, .pub, .erc, .legal {
            margin-top: 25px;
            padding: 15px;
            border-radius: 5px;
        }
        .meta { background: #eef4f8; }
        .pub { background: #f8f8f8; }
        .erc { background: #eef2f4; }
        .legal { background: #f3f3f3; font-size: 0.9em; color: #555; }
        a { color: #1a3d5d; text-decoration: none; }
        a:hover { text-decoration: underline; }
        .publisher { margin-bottom: 10px; }
    </style>
</head>
<body>
    <h1><xsl:value-of select="book_head/main_title"/></h1>
    <h2><xsl:value-of select="book_head/subtitle"/></h2>
    <p><strong>Series:</strong> <xsl:value-of select="book_head/series_title"/></p>

    <div class="meta">
        <p><strong>Discipline:</strong> <xsl:value-of select="book_head/discipline"/></p>
        <p><strong>Field Director:</strong> <xsl:value-of select="book_head/field_director"/></p>
        <p><strong>Subject Head:</strong> <xsl:value-of select="book_head/subject_head"/></p>
        <p><strong>Coordinated by:</strong> <xsl:value-of select="book_head/coordinator"/></p>
    </div>

    <div class="pub">
        <h3>Publication Information</h3>
        <p><strong>First published:</strong> <xsl:value-of select="book_head/publication/first_published"/></p>

        <xsl:for-each select="book_head/publication/publishers/publisher">
            <div class="publisher">
                <p><strong>Publisher:</strong> <xsl:value-of select="name"/></p>
                <p><xsl:value-of select="address"/></p>
                <p>Website: <a href="{website}" target="_blank"><xsl:value-of select="website"/></a></p>
            </div>
        </xsl:for-each>

        <p><strong>ISBN:</strong> <xsl:value-of select="book_head/publication/isbn"/></p>
        <p><strong>Copyright:</strong> <xsl:value-of select="book_head/publication/copyright"/></p>
        <p><strong>LCCN:</strong> <xsl:value-of select="book_head/publication/library_info/lccn"/></p>
        <p><xsl:value-of select="book_head/publication/library_info/british_library"/></p>
    </div>

    <div class="erc">
        <h3>ERC Codes</h3>
        <ul>
            <xsl:for-each select="book_head/erc_codes/code">
                <li><strong><xsl:value-of select="@id"/></strong>: <xsl:value-of select="."/></li>
            </xsl:for-each>
        </ul>
    </div>

    <div class="legal">
        <h3>Legal and License Information</h3>
        <p><xsl:value-of select="book_head/legal_note/download_info"/></p>
        <p><xsl:value-of select="book_head/legal_note/terms"/></p>
        <p><xsl:value-of select="book_head/legal_note/rights"/></p>
    </div>

</body>
</html>
</xsl:template>

</xsl:stylesheet>
