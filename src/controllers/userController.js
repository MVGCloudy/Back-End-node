const tableController = require("./tableController");

function bind(table, handler) {
  return (req, res, next) => {
    req.params.table = table;
    return handler(req, res, next);
  };
}

exports.getUsers = bind("customers", tableController.getAll);
exports.getUserById = bind("customers", tableController.getById);
exports.createUser = bind("customers", tableController.create);
exports.updateUser = bind("customers", tableController.update);
exports.deleteUser = bind("customers", tableController.remove);
