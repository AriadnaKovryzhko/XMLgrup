<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:key name="items-by-city" match="item" use="@city"/>
  <xsl:key name="items-by-org" match="item" use="concat(@city, '|', @org)"/>

  <xsl:template match="/">
    <html>
      <head>
        <title>Группировка товаров</title>
      </head>
      <body>
        <h1>Товары по городам и организациям</h1>
        
        <xsl:for-each select="orgs/item[generate-id() = generate-id(key('items-by-city', @city)[1])]">
          <xsl:sort select="@city"/>
          
          <div style="background-color: #f0f8ff; padding: 10px; margin: 10px 0;">
            <h2>Город: <xsl:value-of select="@city"/></h2>
            
            <xsl:for-each select="key('items-by-city', @city)[generate-id() = generate-id(key('items-by-org', concat(@city, '|', @org))[1])]">
              <xsl:sort select="@org"/>
              
              <div style="background-color: #f9f9f9; padding: 8px; margin: 5px 0;">
                <h3>Организация: <xsl:value-of select="@org"/></h3>
                
                <ul>
                  <xsl:for-each select="key('items-by-org', concat(@city, '|', @org))">
                    <xsl:sort select="@title"/>
                    <li>
                      <strong><xsl:value-of select="@title"/></strong> - 
                      Количество: <xsl:value-of select="@value"/>
                    </li>
                  </xsl:for-each>
                </ul>
              </div>
            </xsl:for-each>
          </div>
        </xsl:for-each>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>