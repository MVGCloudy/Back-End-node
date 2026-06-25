# Food and Drink Backend

## Local development

```bash
npm install
cp .env.example .env
npm run dev
```

The API runs at `http://localhost:2020` by default.

## Production

Start the server with:

```bash
npm ci --omit=dev
npm start
```

The server listens on the `PORT` environment variable required by the hosting
platform. See [docs/deployment_guide.md](docs/deployment_guide.md) for the full
Render deployment and MySQL import instructions.

## Example endpoints

```text
GET http://localhost:2020/health
GET http://localhost:2020/api/products
GET http://localhost:2020/api/products/1
```
