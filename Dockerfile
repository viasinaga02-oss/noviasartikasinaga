FROM php:8.3-apache

RUN docker-php-ext-install mysqli \
    && a2enmod rewrite

COPY . /var/www/html/

RUN mkdir -p /var/www/init \
    && mv /var/www/html/database.sql /var/www/init/database.sql \
    && chown -R www-data:www-data /var/www/html /var/www/init

ENV APP_DATABASE_SQL=/var/www/init/database.sql

EXPOSE 80

CMD ["apache2-foreground"]
