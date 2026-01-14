FROM node:20-alpine

ARG UID=1000
ARG GID=1000

WORKDIR /app

# Ajusta UID/GID do usuário node para bater com o host
RUN set -eux; \
  deluser node || true; \
  addgroup -g ${GID} node; \
  adduser -D -u ${UID} -G node node

RUN npm install -g pnpm

# Entrypoint
COPY saas-docker/frontend/entrypoint.sh /usr/local/bin/entrypoint.sh

USER appuser

EXPOSE 3000

ENTRYPOINT ["sh", "/usr/local/bin/entrypoint.sh"]
CMD ["pnpm", "run", "dev", "--hostname", "0.0.0.0"]
