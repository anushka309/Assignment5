#!/bin/bash
# ================================================================
# build.sh — Compiles all Java source files into classes/
# ================================================================
# Requirements:
#   1. JDK 8+ installed (javac in PATH)
#   2. Tomcat's servlet-api.jar on classpath (set TOMCAT_HOME below)
#   3. mysql-connector-java-8.0.13.jar placed in WebContent/WEB-INF/lib/
#
# Usage:
#   chmod +x build.sh
#   ./build.sh
# ================================================================

set -e

# ── CONFIGURE THESE ──────────────────────────────────────────────
TOMCAT_HOME="/opt/tomcat"          # Change to your Tomcat installation path
MYSQL_JAR="WebContent/WEB-INF/lib/mysql-connector-java-8.0.13.jar"
# ─────────────────────────────────────────────────────────────────

SERVLET_API="$TOMCAT_HOME/lib/servlet-api.jar"
SRC_DIR="src"
OUT_DIR="classes"

# Validate
if [ ! -f "$SERVLET_API" ]; then
  echo "ERROR: servlet-api.jar not found at $SERVLET_API"
  echo "       Set TOMCAT_HOME to your Tomcat installation directory."
  exit 1
fi

if [ ! -f "$MYSQL_JAR" ]; then
  echo "ERROR: MySQL connector JAR not found at $MYSQL_JAR"
  echo "       Download mysql-connector-java-8.0.13.jar and place it in WebContent/WEB-INF/lib/"
  exit 1
fi

mkdir -p "$OUT_DIR"

echo "Compiling Java source files..."
javac -cp "$SERVLET_API:$MYSQL_JAR" \
      -sourcepath "$SRC_DIR" \
      -d "$OUT_DIR" \
      $(find "$SRC_DIR" -name "*.java")

echo ""
echo "Build successful! .class files written to: $OUT_DIR/"
find "$OUT_DIR" -name "*.class" | sort | sed 's|^|  |'

echo ""
echo "Next: Copy classes to WebContent/WEB-INF/classes/ and deploy to Tomcat."
