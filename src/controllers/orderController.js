const tableController = require("./tableController");

function bind(table, handler) {
  return (req, res, next) => {
    req.params.table = table;
    return handler(req, res, next);
  };
}

exports.getOrders = bind("orders", tableController.getAll);
exports.createOrder = bind("orders", tableController.create);
exports.getOrderById = bind("orders", tableController.getById);
exports.updateOrder = bind("orders", tableController.update);
exports.deleteOrder = bind("orders", tableController.remove);
