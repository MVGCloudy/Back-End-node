const db = require("../config/db");
const tableController = require("./tableController");

function bind(table, handler) {
  return (req, res, next) => {
    req.params.table = table;
    return handler(req, res, next);
  };
}

exports.getCart = async (req, res) => {
  try {
    const userId = req.query.user_id;
    const params = [];
    let whereSql = "";

    if (userId) {
      whereSql = "WHERE carts.user_id = ?";
      params.push(userId);
    }

    const [cartItems] = await db.query(
      `
        SELECT
          carts.id AS cart_id,
          carts.user_id,
          carts.product_id,
          carts.quantity,
          products.*
        FROM carts
        LEFT JOIN products ON products.id = carts.product_id
        ${whereSql}
        ORDER BY carts.id DESC
      `,
      params,
    );

    res.json({
      success: true,
      table: "carts",
      data: cartItems,
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: error.message,
    });
  }
};

exports.addToCart = async (req, res) => {
  try {
    const { user_id, product_id } = req.body;
    const quantity = Math.max(Number(req.body.quantity || 1), 1);

    if (!user_id || !product_id) {
      return res.status(400).json({
        success: false,
        message: "user_id and product_id are required",
      });
    }

    const [existingItems] = await db.query(
      "SELECT id, quantity FROM carts WHERE user_id = ? AND product_id = ? LIMIT 1",
      [user_id, product_id],
    );

    if (existingItems.length > 0) {
      const existing = existingItems[0];
      await db.query("UPDATE carts SET quantity = ? WHERE id = ?", [
        existing.quantity + quantity,
        existing.id,
      ]);

      return res.json({
        success: true,
        table: "carts",
        id: existing.id,
        message: "Cart updated",
      });
    }

    const [result] = await db.query(
      "INSERT INTO carts (user_id, product_id, quantity) VALUES (?, ?, ?)",
      [user_id, product_id, quantity],
    );

    return res.status(201).json({
      success: true,
      table: "carts",
      id: result.insertId,
      message: "Cart saved",
    });
  } catch (error) {
    return res.status(500).json({
      success: false,
      message: error.message,
    });
  }
};

exports.updateCartForUser = async (req, res) => {
  try {
    const { user_id, product_id, quantity } = req.body;

    if (!user_id || !product_id || !quantity) {
      return res.status(400).json({
        success: false,
        message: "user_id, product_id, and quantity are required",
      });
    }

    await db.query(
      "UPDATE carts SET quantity = ? WHERE user_id = ? AND product_id = ?",
      [Math.max(Number(quantity), 1), user_id, product_id],
    );

    return res.json({
      success: true,
      table: "carts",
      message: "Cart updated",
    });
  } catch (error) {
    return res.status(500).json({
      success: false,
      message: error.message,
    });
  }
};

exports.deleteCartForUser = async (req, res) => {
  try {
    const { user_id, product_id } = req.query;

    if (!user_id || !product_id) {
      return res.status(400).json({
        success: false,
        message: "user_id and product_id are required",
      });
    }

    const [result] = await db.query(
      "DELETE FROM carts WHERE user_id = ? AND product_id = ?",
      [user_id, product_id],
    );

    return res.json({
      success: true,
      deleted: result.affectedRows > 0,
      table: "carts",
      message: "Cart deleted",
    });
  } catch (error) {
    return res.status(500).json({
      success: false,
      message: error.message,
    });
  }
};

exports.getCartById = bind("carts", tableController.getById);
exports.updateCart = bind("carts", tableController.update);
exports.deleteCart = bind("carts", tableController.remove);
