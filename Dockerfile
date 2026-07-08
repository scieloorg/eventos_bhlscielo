FROM --platform=linux/amd64 debian:12-slim AS glibc32

RUN set -eux; \
    apt-get update; \
    apt-get install -y --no-install-recommends \
        libc6-i386 \
        lib32stdc++6; \
    rm -rf /var/lib/apt/lists/*

FROM --platform=linux/amd64 php:8.5-cli-alpine

RUN set -eux; \
    apk add --no-cache libxslt; \
    apk add --no-cache --virtual .build-deps $PHPIZE_DEPS libxslt-dev; \
    docker-php-ext-install xsl; \
    apk del .build-deps

COPY --from=glibc32 /usr/lib32 /usr/lib32
COPY --from=glibc32 /lib/ld-linux.so.2 /lib/ld-linux.so.2

WORKDIR /var/www/eventos_bhlscielo_org

COPY htdocs ./htdocs
COPY cgi-bin ./cgi-bin
COPY bases ./bases
COPY docker/router.php ./docker/router.php
COPY docker/security-headers.php ./docker/security-headers.php
COPY docker/php-legacy.ini /usr/local/etc/php/conf.d/legacy-charset.ini
COPY docker/docker-entrypoint.sh /usr/local/bin/eventos-entrypoint

RUN chmod +x /usr/local/bin/eventos-entrypoint \
    && chmod +x /var/www/eventos_bhlscielo_org/cgi-bin/wxis.exe \
    && find /var/www/eventos_bhlscielo_org/bases -type d -exec chmod 775 {} \; \
    && find /var/www/eventos_bhlscielo_org/bases -type f -exec chmod 664 {} \; \
    && chown -R www-data:www-data /var/www/eventos_bhlscielo_org

ENTRYPOINT ["eventos-entrypoint"]
CMD ["php", "-S", "0.0.0.0:80", "-t", "htdocs", "docker/router.php"]
