const db = require("../config/db");

async function countRows(table) {
  const [rows] = await db.query(`SELECT COUNT(*) AS total FROM ${table}`);
  return rows[0]?.total || 0;
}

exports.getDashboard = async (req, res) => {
  try {
    const [users, categories, products, carts, favorites, orders, reviews] =
      await Promise.all([
        countRows("users"),
        countRows("categories"),
        countRows("products"),
        countRows("carts"),
        countRows("favorites"),
        countRows("orders"),
        countRows("reviews"),
      ]);

    res.json({
      success: true,
      data: {
        users,
        categories,
        products,
        carts,
        favorites,
        orders,
        reviews,
      },
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: error.message,
    });
  }
};

exports.getSettings = async (req, res) => {
  res.json({
    success: true,
    data: {
      application: "food_and_drink",
      status: "ok",
    },
  });
};
