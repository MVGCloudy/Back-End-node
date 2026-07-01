const db = require("../config/db");

exports.register = async (req, res) => {
  res.status(200).json({
    success: true,
    message:
      "Auth endpoint is available, but registration logic is not wired yet",
  });
};

exports.login = async (req, res) => {
  try {
    const account = (
      req.body.account ||
      req.body.phone ||
      req.body.email ||
      req.body.username ||
      ""
    )
      .toString()
      .trim();
    const password = (req.body.password || "").toString();

    if (!account || !password) {
      return res.status(400).json({
        success: false,
        message: "Phone number and password are required",
      });
    }

    const normalizedPhone = account.replace(/[^0-9]+/g, "");
    const [customers] = await db.query(
      `
        SELECT
          id,
          fullName,
          email,
          phone,
          profileImageUrl,
          address,
          isActive,
          createdAt,
          updatedAt
        FROM customers
        WHERE
          password = ?
          AND isActive = 1
          AND (
            phone = ?
            OR REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(phone, '+', ''), '-', ''), ' ', ''), '(', ''), ')', '') = ?
          )
        LIMIT 1
      `,
      [password, account, normalizedPhone],
    );

    if (customers.length === 0) {
      return res.status(401).json({
        success: false,
        message: "Invalid phone number or password. Please try again",
      });
    }

    return res.json({
      success: true,
      data: customers[0],
    });
  } catch (error) {
    return res.status(500).json({
      success: false,
      message: "Failed to login",
      error: error.message,
    });
  }
};

exports.logout = async (req, res) => {
  res.status(200).json({
    success: true,
    message: "Logged out",
  });
};

exports.me = async (req, res) => {
  res.json({
    success: true,
    user: req.user || null,
  });
};
