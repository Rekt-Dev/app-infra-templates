#!/bin/sh
# /opt/tomcat10/bin/setenv.sh - JVM options, read at start.
# Use either this file or CATALINA_OPTS in the service unit, not both.

# Fixed heap size
CATALINA_OPTS="-Xms1g -Xmx1g"
# Heap dump when memory runs out
CATALINA_OPTS="$CATALINA_OPTS -XX:+HeapDumpOnOutOfMemoryError -XX:HeapDumpPath=/opt/tomcat10/logs"
# Garbage collection log, rotated
CATALINA_OPTS="$CATALINA_OPTS -Xlog:gc*:file=/opt/tomcat10/logs/gc.log:time:filecount=5,filesize=10m"
export CATALINA_OPTS
