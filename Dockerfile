FROM php:8-fpm-alpine

LABEL version="2026-12-06"
LABEL description="PHP + Extensions - mysqli/pdo_mysql/exif/gd/mbstring"

RUN apk add --no-cache oniguruma oniguruma-dev && \
  docker-php-ext-install mysqli pdo pdo_mysql exif mbstring && \
  apk del --no-cache oniguruma-dev && \
  apk add --no-cache freetype libpng libjpeg-turbo freetype-dev libpng-dev libjpeg-turbo-dev && \
   docker-php-ext-configure gd \
    --with-freetype \
    --with-jpeg \
  NPROC=$(grep -c ^processor /proc/cpuinfo 2>/dev/null || 1) && \
  docker-php-ext-install -j$(nproc) gd && \
  apk del --no-cache freetype-dev libpng-dev libjpeg-turbo-dev

EXPOSE 9000
