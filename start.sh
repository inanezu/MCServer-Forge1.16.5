#!/usr/bin/env sh

cd "$(dirname "$0")/server" || exit 1

if ! java -version 2>&1 | grep -q 'version "1\.8\.'; then
    echo "Forge 1.16.5 requires Java 8. Rebuild the Codespace container and try again." >&2
    exit 1
fi

FORGE_VERSION="1.16.5-36.2.42"
FORGE_JAR="forge-${FORGE_VERSION}.jar"
FORGE_INSTALLER="forge-${FORGE_VERSION}-installer.jar"

if [ ! -f "$FORGE_JAR" ]; then
    if [ ! -f "$FORGE_INSTALLER" ]; then
        echo "Forge installer not found: $FORGE_INSTALLER" >&2
        exit 1
    fi

    java -jar "$FORGE_INSTALLER" --installServer || exit 1
fi

screen -dmS minecraft java -Xmx6G -Xms2G -jar "$FORGE_JAR" nogui || exit 1
sleep 3
screen -r minecraft
echo "==> Server has started in background"
