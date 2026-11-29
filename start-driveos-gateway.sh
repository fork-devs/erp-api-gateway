#!/bin/sh
set -eu

umask 077
resty /usr/local/share/driveos/render-kong.lua /etc/kong/kong.template.yml "$KONG_DECLARATIVE_CONFIG"
exec /entrypoint.sh "$@"
