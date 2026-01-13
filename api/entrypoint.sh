#!/bin/sh
set -e

echo "🚀 Entrypoint iniciado..."

echo "📦 Instalando dependências PHP..."
composer install --no-interaction --prefer-dist

echo "🐘 Iniciando PHP-FPM..."
exec "$@"
