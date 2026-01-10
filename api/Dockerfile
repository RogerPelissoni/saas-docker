# Base PHP-FPM
FROM php:8.2-fpm-alpine

WORKDIR /var/www

# Dependências do sistema
RUN apk add --no-cache \
    bash \
    git \
    libzip-dev \
    oniguruma-dev \
    zip \
    unzip \
    curl \
    && docker-php-ext-install pdo pdo_mysql mbstring zip bcmath

# Composer
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

# Copia composer.json e composer.lock primeiro
COPY composer.json composer.lock* ./

# Instala dependências do PHP (sem scripts para evitar erro com artisan)
RUN composer install --no-interaction --prefer-dist --optimize-autoloader --no-dev --no-scripts

# Copia todo o código da aplicação
COPY . .

# --- Criação das pastas e permissões simples ---
RUN mkdir -p storage/logs storage/framework/cache/data bootstrap/cache \
    && chmod -R 777 storage bootstrap/cache

# Expõe porta interna do PHP-FPM
EXPOSE 9000

# Inicia PHP-FPM
CMD ["php-fpm"]
