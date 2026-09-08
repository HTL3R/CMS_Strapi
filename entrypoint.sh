#!/bin/bash
set -e

cd /srv/app

if [ ! -f package.json ]; then
  echo ">> No Strapi project found in ./app — scaffolding a fresh one..."
  npx --yes create-strapi-app@latest . \
    --typescript \
    --no-git-init \
    --skip-cloud \
    --install \
    --dbclient=postgres \
    --dbhost="${DATABASE_HOST}" \
    --dbport="${DATABASE_PORT}" \
    --dbname="${DATABASE_NAME}" \
    --dbusername="${DATABASE_USERNAME}" \
    --dbpassword="${DATABASE_PASSWORD}"
  echo ">> Scaffold complete."
fi

if [ ! -d node_modules ] || [ -z "$(ls -A node_modules 2>/dev/null)" ]; then
  echo ">> Installing dependencies..."
  npm install
fi

exec "$@"
