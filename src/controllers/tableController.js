const db = require("../config/db");

const tableConfig = {
  customers: {
    table: "customers",
    fields: [
      "fullName",
      "email",
      "phone",
      "password",
      "profileImageUrl",
      "address",
      "isActive",
    ],
    orderBy: "id DESC",
  },
  categories: {
    table: "categories",
    fields: ["name", "description", "image", "status"],
    orderBy: "id DESC",
  },
  products: {
    table: "products",
    fields: [
      "category_id",
      "name",
      "description",
      "price",
      "imageUrl",
      "stock",
      "status",
    ],
    orderBy: "id DESC",
    listSql: `
      SELECT
        p.*,
        c.name AS category_name
      FROM products p
      LEFT JOIN categories c ON c.id = p.category_id
      ORDER BY p.id DESC
    `,
    detailSql: `
      SELECT
        p.*,
        c.name AS category_name
      FROM products p
      LEFT JOIN categories c ON c.id = p.category_id
      WHERE p.id = ?
      LIMIT 1
    `,
  },
  carts: {
    table: "carts",
    fields: ["user_id", "product_id", "quantity"],
    orderBy: "id DESC",
    listSql: `
      SELECT
        carts.*,
        customers.fullName AS user_name,
        products.name AS product_name,
        products.price AS product_price,
        products.imageUrl AS product_imageUrl
      FROM carts
      LEFT JOIN customers ON customers.id = carts.user_id
      LEFT JOIN products ON products.id = carts.product_id
      ORDER BY carts.id DESC
    `,
  },
  favorites: {
    table: "favorites",
    fields: ["user_id", "product_id"],
    orderBy: "id DESC",
    listSql: `
      SELECT
        favorites.*,
        customers.fullName AS user_name,
        products.name AS product_name,
        products.price AS product_price,
        products.imageUrl AS product_imageUrl
      FROM favorites
      LEFT JOIN customers ON customers.id = favorites.user_id
      LEFT JOIN products ON products.id = favorites.product_id
      ORDER BY favorites.id DESC
    `,
  },
  orders: {
    table: "orders",
    fields: [
      "user_id",
      "total",
      "status",
      "delivery_address",
      "phone",
      "payment_method",
      "payment_status",
      "note",
    ],
    orderBy: "id DESC",
    listSql: `
      SELECT
        orders.*,
        customers.fullName AS user_name,
        customers.email AS user_email
      FROM orders
      LEFT JOIN customers ON customers.id = orders.user_id
      ORDER BY orders.id DESC
    `,
  },
  order_items: {
    table: "order_items",
    fields: ["order_id", "product_id", "quantity", "price", "subtotal"],
    orderBy: "id DESC",
    listSql: `
      SELECT
        order_items.*,
        products.name AS product_name,
        products.imageUrl AS product_imageUrl
      FROM order_items
      LEFT JOIN products ON products.id = order_items.product_id
      ORDER BY order_items.id DESC
    `,
  },
  reviews: {
    table: "reviews",
    fields: ["user_id", "product_id", "rating", "comment", "status"],
    orderBy: "id DESC",
    listSql: `
      SELECT
        reviews.*,
        customers.fullName AS user_name,
        products.name AS product_name
      FROM reviews
      LEFT JOIN customers ON customers.id = reviews.user_id
      LEFT JOIN products ON products.id = reviews.product_id
      ORDER BY reviews.id DESC
    `,
  },
  banner_promos: {
    table: "banner_promos",
    fields: ["title", "imageUrl", "url", "displayOrder", "isActive"],
    orderBy: "isActive DESC, displayOrder ASC, id DESC",
    listSql: `
      SELECT *
      FROM banner_promos
      WHERE isActive = 1
      ORDER BY displayOrder ASC, id DESC
    `,
  },
};

function getConfig(req) {
  const config = tableConfig[req.params.table];

  if (!config) {
    const error = new Error("Table is not allowed");
    error.statusCode = 404;
    throw error;
  }

  return config;
}

function pickFields(body, allowedFields) {
  const fields = [];
  const values = [];

  allowedFields.forEach((field) => {
    if (Object.prototype.hasOwnProperty.call(body, field)) {
      fields.push(field);
      values.push(body[field]);
    }
  });

  return { fields, values };
}

exports.getAll = async (req, res) => {
  try {
    const config = getConfig(req);
    const sql =
      config.listSql ||
      `SELECT * FROM ${config.table} ORDER BY ${config.orderBy}`;
    const [rows] = await db.query(sql);

    res.json({
      success: true,
      table: config.table,
      data: rows,
    });
  } catch (error) {
    res.status(error.statusCode || 500).json({
      success: false,
      message: error.message,
    });
  }
};

exports.getById = async (req, res) => {
  try {
    const config = getConfig(req);
    const sql =
      config.detailSql || `SELECT * FROM ${config.table} WHERE id = ? LIMIT 1`;
    const [rows] = await db.query(sql, [req.params.id]);

    if (rows.length === 0) {
      return res.status(404).json({
        success: false,
        message: "Record not found",
      });
    }

    return res.json({
      success: true,
      table: config.table,
      data: rows[0],
    });
  } catch (error) {
    return res.status(error.statusCode || 500).json({
      success: false,
      message: error.message,
    });
  }
};

exports.create = async (req, res) => {
  try {
    const config = getConfig(req);
    const { fields, values } = pickFields(req.body, config.fields);

    if (fields.length === 0) {
      return res.status(400).json({
        success: false,
        message: "No valid fields provided",
      });
    }

    const placeholders = fields.map(() => "?").join(", ");
    const [result] = await db.query(
      `INSERT INTO ${config.table} (${fields.join(", ")}) VALUES (${placeholders})`,
      values,
    );

    return res.status(201).json({
      success: true,
      table: config.table,
      id: result.insertId,
      message: "Record created",
    });
  } catch (error) {
    return res.status(500).json({
      success: false,
      message: error.message,
    });
  }
};

exports.update = async (req, res) => {
  try {
    const config = getConfig(req);
    const { fields, values } = pickFields(req.body, config.fields);

    if (fields.length === 0) {
      return res.status(400).json({
        success: false,
        message: "No valid fields provided",
      });
    }

    const setSql = fields.map((field) => `${field} = ?`).join(", ");
    await db.query(`UPDATE ${config.table} SET ${setSql} WHERE id = ?`, [
      ...values,
      req.params.id,
    ]);

    return res.json({
      success: true,
      table: config.table,
      message: "Record updated",
    });
  } catch (error) {
    return res.status(500).json({
      success: false,
      message: error.message,
    });
  }
};

exports.remove = async (req, res) => {
  try {
    const config = getConfig(req);
    await db.query(`DELETE FROM ${config.table} WHERE id = ?`, [req.params.id]);

    res.json({
      Deleted: true,
      table: config.table,
      message: "Record deleted",
    });
    if (config.table == 0) {
      res.json({
        Deleted: false,
        table: config.table,
        message: "Record not found",
      });
    }
  } catch (error) {
    res.status(500).json({
      success: false,
      message: error.message,
    });
  }
};
