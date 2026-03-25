<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:gmd="http://www.isotc211.org/2005/gmd"
  xmlns:gco="http://www.isotc211.org/2005/gco"
  xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
  exclude-result-prefixes="gmd gco">

  <xsl:output method="xml" version="1.0" encoding="UTF-8" indent="yes"/>

  <!-- Start at root, extract gmd:MD_Metadata -->
  <xsl:template match="/">
    <xsl:apply-templates select="//gmd:MD_Metadata"/>
  </xsl:template>

  <!-- Copy the MD_Metadata subtree and inject namespaces + schemaLocation -->
  <xsl:template match="gmd:MD_Metadata">
    <gmd:MD_Metadata
      xmlns:gmd="http://www.isotc211.org/2005/gmd"
      xmlns:gco="http://www.isotc211.org/2005/gco"
      xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
      xsi:schemaLocation="http://www.isotc211.org/2005/gmd 
                          https://www.isotc211.org/2005/gmd/gmd.xsd
                          http://www.isotc211.org/2005/gmx 
                          https://www.isotc211.org/2005/gmx/gmx.xsd
                          http://www.isotc211.org/2005/srv 
                          http://schemas.opengis.net/iso/19139/20060504/srv/srv.xsd">

      <xsl:apply-templates select="node()"/>
    </gmd:MD_Metadata>
  </xsl:template>

  <!-- Identity copy for everything inside -->
  <xsl:template match="node()|@*">
    <xsl:copy>
      <xsl:apply-templates select="node()|@*"/>
    </xsl:copy>
  </xsl:template>

</xsl:stylesheet>


