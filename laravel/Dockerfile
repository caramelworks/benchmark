FROM php:8.3-cli AS base

# Install system deps and PHP extensions
RUN apt-get update && apt-get install -y \
    unzip git curl libzip-dev libonig-dev libxml2-dev \
    && docker-php-ext-install pcntl zip mbstring xml opcache \
    && rm -rf /var/lib/apt/lists/*

# Install Composer
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

# Install FrankenPHP standalone binary
ADD https://github.com/dunglas/frankenphp/releases/latest/download/frankenphp-linux-x86_64 /usr/local/bin/frankenphp
RUN chmod +x /usr/local/bin/frankenphp

WORKDIR /app

# Create Laravel project
RUN composer create-project laravel/laravel . --prefer-dist --no-interaction

# Install Octane
RUN composer require laravel/octane --no-interaction
RUN php artisan octane:install --server=frankenphp --no-interaction || true

# Install API routes support and copy benchmark route
RUN php artisan install:api --no-interaction || true
COPY routes.php /app/routes/api.php

# Clear any stale cache and re-cache
RUN php artisan config:cache && php artisan route:cache

EXPOSE 8000

CMD ["php", "artisan", "octane:start", "--server=frankenphp", "--host=0.0.0.0", "--port=8000"]
