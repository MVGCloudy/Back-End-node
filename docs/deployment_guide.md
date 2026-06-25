# Deploy to Render

## Local Development

1. Install dependencies with `npm install`.
2. Copy `.env.example` to `.env` and set your database values.
3. Start the development server with `npm run dev`.

## Before You Deploy

Render runs the Node.js API, but the database on your computer cannot be reached
from Render. Create a hosted MySQL-compatible database first. You can either:

- use an external hosted MySQL or MariaDB provider; or
- deploy MySQL as a private service with a persistent disk on Render.

Create an empty database named `food_and_drink`, then import the included dump:

```bash
mysql -h YOUR_DB_HOST -P 3306 -u YOUR_DB_USER -p food_and_drink < database/food_and_drink2.sql
```

The command asks for the password without saving it in your terminal history.
Use the host, port, username, and database name supplied by your provider. Some
providers also require you to allow your current IP address before importing.

## Deploy the API

1. Push this project to GitHub, GitLab, or Bitbucket. Do not commit `.env`,
   `node_modules`, or Firebase/service-account JSON files.
2. Sign in to Render and choose **New > Blueprint**.
3. Connect the repository. Render detects `render.yaml` at the repository root.
4. Enter the requested `DB_HOST`, `DB_USER`, and `DB_PASSWORD` values.
5. Change `DB_PORT` or `DB_NAME` if they differ from the defaults.
6. Set `DB_SSL=true` if your database provider requires TLS. Keep
   `DB_SSL_REJECT_UNAUTHORIZED=true` unless the provider explicitly tells you
   otherwise.
7. Apply the Blueprint and wait for the deployment to finish.

Do not add a `PORT` variable in Render. Render supplies it automatically, and
the server now listens on that value.

## Verify the Deployment

Open these URLs, replacing the example hostname with the URL Render gives you:

```text
https://food-and-drink-api.onrender.com/health
https://food-and-drink-api.onrender.com/api/products
```

The health endpoint should return:

```json
{"status":"ok"}
```

If `/health` works but `/api/products` fails, the web service is running and the
database variables, network access, SQL import, or TLS setting needs attention.

## Mobile App Configuration

Replace the mobile app's local API base URL (for example,
`http://localhost:2020`) with the Render service URL. Use HTTPS and do not append
a trailing slash if the mobile app already adds endpoint paths.

On Render's free web-service plan, the API can spin down after inactivity, so
the first request after a quiet period may be slower.

## Notes

- The server entry point is `src/server.js`.
- The app listens on `PORT` from the environment, or `2020` by default.
- The Render health check path is `/health`.
