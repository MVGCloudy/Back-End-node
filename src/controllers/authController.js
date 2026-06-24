exports.register = async (req, res) => {
  res.status(200).json({
    success: true,
    message:
      "Auth endpoint is available, but registration logic is not wired yet",
  });
};

exports.login = async (req, res) => {
  res.status(200).json({
    success: true,
    message: "Auth endpoint is available, but login logic is not wired yet",
  });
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
