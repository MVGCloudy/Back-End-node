const tableController = require("./tableController");

function bind(table, handler) {
  return (req, res, next) => {
    req.params.table = table;
    return handler(req, res, next);
  };
}

exports.getCart = bind("carts", tableController.getAll);
exports.addToCart = bind("carts", tableController.create);
exports.getCartById = bind("carts", tableController.getById);
exports.updateCart = bind("carts", tableController.update);
exports.deleteCart = bind("carts", tableController.remove);
