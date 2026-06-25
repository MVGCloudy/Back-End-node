const db = require("../config/db");
const tableController = require("./tableController");

function bind(table, handler) {
  return (req, res, next) => {
    req.params.table = table;
    return handler(req, res, next);
  };
}

exports.getFavorites = async (req, res) => {
  try {
    const userId = req.query.user_id;
    const params = [];
    let whereSql = "";

    if (userId) {
      whereSql = "WHERE favorites.user_id = ?";
      params.push(userId);
    }

    const [favorites] = await db.query(
      `
        SELECT
          favorites.id AS favorite_id,
          favorites.user_id,
          favorites.product_id,
          products.*
        FROM favorites
        LEFT JOIN products ON products.id = favorites.product_id
        ${whereSql}
        ORDER BY favorites.id DESC
      `,
      params,
    );

    res.json({
      success: true,
      table: "favorites",
      data: favorites,
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: error.message,
    });
  }
};

exports.addFavorite = async (req, res) => {
  try {
    const { user_id, product_id } = req.body;

    if (!user_id || !product_id) {
      return res.status(400).json({
        success: false,
        message: "user_id and product_id are required",
      });
    }

    await db.query(
      `
        INSERT INTO favorites (user_id, product_id)
        VALUES (?, ?)
        ON DUPLICATE KEY UPDATE product_id = VALUES(product_id)
      `,
      [user_id, product_id],
    );

    return res.status(201).json({
      success: true,
      table: "favorites",
      message: "Favorite saved",
    });
  } catch (error) {
    return res.status(500).json({
      success: false,
      message: error.message,
    });
  }
};

exports.deleteFavoriteForUser = async (req, res) => {
  try {
    const { user_id, product_id } = req.query;

    if (!user_id || !product_id) {
      return res.status(400).json({
        success: false,
        message: "user_id and product_id are required",
      });
    }

    const [result] = await db.query(
      "DELETE FROM favorites WHERE user_id = ? AND product_id = ?",
      [user_id, product_id],
    );

    return res.json({
      success: true,
      deleted: result.affectedRows > 0,
      table: "favorites",
      message: "Favorite deleted",
    });
  } catch (error) {
    return res.status(500).json({
      success: false,
      message: error.message,
    });
  }
};

exports.getFavoriteById = bind("favorites", tableController.getById);
exports.updateFavorite = bind("favorites", tableController.update);
exports.deleteFavorite = bind("favorites", tableController.remove);
