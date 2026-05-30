<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
                xmlns:mvn="http://maven.apache.org/POM/4.0.0"
                xmlns="http://maven.apache.org/POM/4.0.0"
                exclude-result-prefixes="mvn">
    <xsl:output method="xml" indent="yes" omit-xml-declaration="yes"/>
    <xsl:strip-space elements="*"/>

    <!-- Identity template, copies everything as is -->
    <xsl:template match="@*|node()">
        <xsl:copy>
            <xsl:apply-templates select="@*|node()"/>
        </xsl:copy>
    </xsl:template>

    <!-- replace dependencyManagement with direct dependencies -->
    <xsl:template match="/*/mvn:dependencyManagement">
        <dependencies>
            <xsl:for-each select="./mvn:dependencies/mvn:dependency">
                    <dependency>
                        <xsl:copy-of select="./*"/>
                    </dependency>
            </xsl:for-each>
        </dependencies>
    </xsl:template>

    <!-- alternative solution of transforming depMgmt to deps,
    which does not allow modifying or filtering individual deps -->
    <!--
    <xsl:template match="/*/mvn:dependencyManagement">
        <xsl:copy-of select="./mvn:dependencies"/>
    </xsl:template>
    -->
</xsl:stylesheet>
