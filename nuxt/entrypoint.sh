#!/bin/sh
set -e

echo "🚀 Entrypoint Nuxt iniciado..."

echo "📦 Instalando dependências PNPM..."
pnpm install

echo "🧩 Iniciando Nuxt..."
exec "$@"
