const db = require("../config/db");
const tableController = require("./tableController");

function bind(table, handler) {
  return (req, res, next) => {
    req.params.table = table;
    return handler(req, res, next);
  };
}

exports.getProducts = async (req, res) => {
  try {
    const [products] = await db.query(`
      SELECT
        * 
      FROM products 
    `);

    res.json({
      success: true,
      data: products,
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: "Failed to get products",
      error: error.message,
    });
  }
};

exports.getProductById = async (req, res) => {
  try {
    const [products] = await db.query(
      `
        SELECT
          p.id,
          p.category_id,
          p.name,
          p.description,
          p.price,
          p.imageUrl,
          p.stock,
          p.status,
          p.created_at,
          p.updated_at,
          c.name
        FROM products p
        LEFT JOIN categories c ON c.id = p.category_id
        WHERE p.id = ?
        LIMIT 1
      `,
      [req.params.id],
    );

    if (products.length === 0) {
      return res.status(404).json({
        success: false,
        message: "Product not found",
      });
    }

    return res.json({
      success: true,
      data: products[0],
    });
  } catch (error) {
    return res.status(500).json({
      success: false,
      message: "Failed to get product",
      error: error.message,
    });
  }
};

exports.createProduct = bind("products", tableController.create);
exports.updateProduct = bind("products", tableController.update);
exports.deleteProduct = bind("products", tableController.remove);
