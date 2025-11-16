FROM dunglas/frankenphp:1-php8.4-trixie AS base

WORKDIR /app

RUN apt-get update && apt-get install --no-install-recommends -y \
    acl \
    file \
    gettext \
    git \
    && rm -rf /var/lib/apt/lists/*

RUN set -eux; \
    install-php-extensions \
        @composer \
        apcu \
        intl \
        opcache \
        zip \
        pdo_mysql \
        pdo_pgsql \
        gd \
        intl \
        xdebug \
    ;

#RUN mv "$PHP_INI_DIR/php.ini-development" "$PHP_INI_DIR/php.ini"

RUN useradd app -u 1000 && chown -R app:app /data/caddy /config/caddy /app
USER app

ENV SERVER_NAME=":8080"
EXPOSE 8080

#ENTRYPOINT ["docker-entrypoint"]

#HEALTHCHECK --start-period=60s CMD curl -f http://localhost:2019/metrics || exit 1
