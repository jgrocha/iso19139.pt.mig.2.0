<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    version="1.0"
    xmlns:gmd="http://www.isotc211.org/2005/gmd"
    xmlns:gco="http://www.isotc211.org/2005/gco"
    xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
    xmlns:gmi="http://www.isotc211.org/2005/gmi"
    xmlns:srv="http://www.isotc211.org/2005/srv"
    xmlns:xlink="http://www.w3.org/1999/xlink"
    xmlns:gsr="http://www.isotc211.org/2005/gsr"
    xmlns:gmx="http://www.isotc211.org/2005/gmx"
    xmlns:gml="http://www.opengis.net/gml"
    xmlns:gts="http://www.isotc211.org/2005/gts"
    exclude-result-prefixes="xsl">

  <!-- Match the root and override namespaces + schemaLocation -->
  <xsl:template match="/gmd:MD_Metadata">
    <gmd:MD_Metadata
      xmlns:gmi="http://www.isotc211.org/2005/gmi"
      xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
      xmlns:gmd="http://www.isotc211.org/2005/gmd"
      xmlns:srv="http://www.isotc211.org/2005/srv"
      xmlns:xlink="http://www.w3.org/1999/xlink"
      xmlns:gsr="http://www.isotc211.org/2005/gsr"
      xmlns:gco="http://www.isotc211.org/2005/gco"
      xmlns:gmx="http://www.isotc211.org/2005/gmx"
      xmlns:gml="http://www.opengis.net/gml"
      xmlns:gts="http://www.isotc211.org/2005/gts"
      xsi:schemaLocation="http://www.isotc211.org/2005/gmd https://www.isotc211.org/2005/gmd/gmd.xsd http://www.isotc211.org/2005/gmx https://www.isotc211.org/2005/gmx/gmx.xsd http://www.isotc211.org/2005/srv http://schemas.opengis.net/iso/19139/20060504/srv/srv.xsd">
      
      <!-- Apply all children except existing language -->
      <xsl:apply-templates select="node()[not(self::gmd:language)]"/>

      <!-- Only override language if it's NOT already por -->
      <xsl:choose>
        <xsl:when test="gmd:language/gmd:LanguageCode/@codeListValue = 'por'">
          <xsl:copy-of select="gmd:language"/>
        </xsl:when>
        <xsl:otherwise>
          <gmd:language xmlns:gml="http://www.opengis.net/gml/3.2">
            <gmd:LanguageCode codeList="http://www.loc.gov/standards/iso639-2/" codeListValue="por">Portuguese</gmd:LanguageCode>
          </gmd:language>
        </xsl:otherwise>
      </xsl:choose>
    </gmd:MD_Metadata>
  </xsl:template>

  <!-- Identity transform: copy all other content as-is -->
  <xsl:template match="@*|node()">
    <xsl:copy>
      <xsl:apply-templates select="@*|node()"/>
    </xsl:copy>
  </xsl:template>

</xsl:stylesheet>
