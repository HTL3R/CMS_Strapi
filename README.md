# Strapi 5 (Postgres)

Strapi has no maintained official image, so this stack builds a small Node image
and scaffolds the project on first run.

    docker compose up -d --build
    docker compose logs -f strapi     # first boot takes a few minutes

The entrypoint creates a fresh Strapi project into `./app` if that folder is
empty, then starts `npm run develop`.

- Admin: http://localhost:8083/admin — create the first admin user there
- API:   http://localhost:8083/api

## Using an existing project
Drop your Strapi project into `./app` (so `./app/package.json` exists) before the
first `up`. The entrypoint skips scaffolding and just installs dependencies.

## Notes
- `node_modules` lives in a named volume so Linux-built native modules (sharp,
  better-sqlite3) aren't shadowed by a host `node_modules`.
- Secrets in `.env` are placeholders — regenerate them before any real use.
- Add a dependency: `docker compose exec strapi npm install <pkg>`
- Reset everything: `docker compose down -v && rm -rf app`
