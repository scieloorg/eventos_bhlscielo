#!/bin/sh
set -eu

APP_ROOT=/var/www/eventos_bhlscielo_org
SERVER_NAME_VALUE=${EVENTOS_SERVER_NAME:-localhost:8080}

if [ -f "$APP_ROOT/htdocs/direve/direve.def" ]; then
    sed -i "s|^SERVERNAME=.*|SERVERNAME=${SERVER_NAME_VALUE}|" "$APP_ROOT/htdocs/direve/direve.def"
fi

exec docker-php-entrypoint "$@"
