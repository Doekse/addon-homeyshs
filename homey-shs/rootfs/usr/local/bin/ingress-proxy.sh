#!/bin/sh
# Writes the nginx configuration for Home Assistant Ingress.
# Usage: ingress-proxy.sh [template] [output]
#
# Fails if the Web App no longer contains what the proxy rewrites. The update
# workflow runs this against each new image, so keep it free of dependencies.
set -eu

TEMPLATE=${1:-/etc/nginx/ingress.conf.template}
OUTPUT=${2:-/run/nginx-ingress.conf}
ASSETS=${HOMEY_WEB_APP_PATH:-/app/node_modules/@athombv/homey-web-app}/assets

fail() {
    echo "[ERROR] Ingress: $1" >&2
    exit 1
}

for text in '`/web/' 'window.location.origin'; do
    grep -qF -- "$text" "$ASSETS"/index-*.js || fail "the Web App no longer contains $text"
done

# Under Ingress the server address has a path, which socket.io would treat as a
# namespace. Keep the address at its origin and pass the path separately. The
# function and variable names are minified, so read them from the Web App.
SOCKET=$(grep -ohE 'this\.__socket=[A-Za-z0-9_$]+\([A-Za-z0-9_$]+,\{autoConnect' "$ASSETS"/index-*.js) ||
    fail "cannot find the socket.io connection in the Web App"
[ "$(echo "$SOCKET" | wc -l)" -eq 1 ] || fail "found more than one socket.io connection"

FUNCTION=$(echo "$SOCKET" | sed -E 's/.*__socket=([^(]+)\(.*/\1/; s/\$/${dollar}/g')
ADDRESS=$(echo "$SOCKET" | sed -E 's/.*\(([^,]+),.*/\1/; s/\$/${dollar}/g')

RULE="      sub_filter 'this.__socket=$FUNCTION($ADDRESS,{autoConnect' 'this.__socket=$FUNCTION(new URL($ADDRESS).origin,{path:\"\$http_x_ingress_path/socket.io\",autoConnect';"

awk -v rule="$RULE" '/__SOCKET_REWRITE__/ { print rule; next } { print }' "$TEMPLATE" > "$OUTPUT"
