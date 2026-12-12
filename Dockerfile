# SmartCrate web app: Apache + PHP with the PostgreSQL extension.
# PHP 8.3 (supported). The legacy pages needed small fixes to run on PHP 8;
# see free_result() in includes/dbconnect.php.
FROM php:8.3-apache

RUN apt-get update \
    && apt-get install -y --no-install-recommends libpq-dev \
    && docker-php-ext-install pgsql \
    && apt-get purge -y --auto-remove libpq-dev \
    && apt-get install -y --no-install-recommends libpq5 \
    && rm -rf /var/lib/apt/lists/*

COPY --chown=www-data:www-data . /var/www/html/

# Move the PHP config out of the web root so it is not publicly served.
RUN mv /var/www/html/docker/php.ini /usr/local/etc/php/conf.d/smartcrate.ini \
    && rm -rf /var/www/html/docker

EXPOSE 80
