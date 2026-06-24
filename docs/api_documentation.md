# API Documentation

## Health Check

- `GET /health`

## Products

- `GET /api/products`
- `GET /api/products/:id`

## Banner Promos

- `GET /api/banner-promos`
- `GET /api/banner-promos/:id`
- Also available as `/api/banner_promos`

## Generic Tables

The backend also exposes CRUD endpoints through `/api/:table` for the allowed tables configured in `src/controllers/tableController.js`.

## Customers

- `GET /api/customers`
- `GET /api/customers/:id`
- `POST /api/customers`
- `PUT /api/customers/:id`
- `DELETE /api/customers/:id`
