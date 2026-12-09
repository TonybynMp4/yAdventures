# shellcheck shell=bash
# Sourced by the server test scripts: the pinned 26.4 server jar. CI keys its jar cache on
# this file's hash, so changing the version here also refreshes the cache.
SERVER_JAR_SHA1=61082a6d523bb729ae1e775a0c3c74bdee576c27
SERVER_JAR_URL=https://piston-data.mojang.com/v1/objects/$SERVER_JAR_SHA1/server.jar

# fetch_server_jar: puts a verified server.jar in the current directory, downloading it if needed
fetch_server_jar() {
  echo "$SERVER_JAR_SHA1  server.jar" | sha1sum -c --status 2>/dev/null && return
  curl -fsSL -o server.jar "$SERVER_JAR_URL"
  echo "$SERVER_JAR_SHA1  server.jar" | sha1sum -c --quiet
}
