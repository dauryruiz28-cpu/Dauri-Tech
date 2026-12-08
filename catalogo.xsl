<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes"/>
  <xsl:template match="/">
    <xsl:for-each select="catalogo/producto">
      <article class="product-card" tabindex="0" role="button">
        <xsl:attribute name="aria-label">Ver detalles de <xsl:value-of select="nombre"/></xsl:attribute>
        <div class="product-visual">
          <img loading="lazy" alt="Imagen de {nombre}">
            <xsl:attribute name="src"><xsl:value-of select="imagen"/></xsl:attribute>
          </img>
        </div>
        <div class="product-info">
          <span class="product-category"><xsl:value-of select="categoria"/></span>
          <h3><xsl:value-of select="nombre"/></h3>
          <p class="product-description"><xsl:value-of select="descripcion"/></p>
          <div class="product-bottom">
            <span class="product-price">US$ <xsl:value-of select="format-number(precio, '#,##0')"/></span>
            <span class="product-stock"><xsl:value-of select="disponibilidad"/></span>
          </div>
          <span class="product-more">Ver detalles →</span>
        </div>
        <div class="product-extra" hidden="hidden">
          <p class="extra-detail"><xsl:value-of select="detalle"/></p>
          <ul class="extra-specs">
            <xsl:for-each select="especificaciones/spec">
              <li><xsl:value-of select="."/></li>
            </xsl:for-each>
          </ul>
          <p class="extra-code">Código: <xsl:value-of select="@id"/></p>
        </div>
      </article>
    </xsl:for-each>
  </xsl:template>
</xsl:stylesheet>
