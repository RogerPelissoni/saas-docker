# Base image Node 20 Alpine
FROM node:20-alpine

WORKDIR /app

# Instala pnpm globalmente
RUN npm install -g pnpm

# Copia package.json e pnpm-lock.yaml para instalar dependências primeiro (cache eficiente)
COPY package*.json ./

# Instala dependências
RUN pnpm install

# Copia o restante do código
COPY . .

# Expõe porta padrão do Nuxt
EXPOSE 3000

# Comando de dev
CMD ["pnpm", "run", "dev", "--hostname", "0.0.0.0"]
