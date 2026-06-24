const tableController = require("./tableController");

function bind(table, handler) {
  return (req, res, next) => {
    req.params.table = table;
    return handler(req, res, next);
  };
}

exports.getCategories = bind("categories", tableController.getAll);
exports.getCategoryById = bind("categories", tableController.getById);
exports.createCategory = bind("categories", tableController.create);
exports.updateCategory = bind("categories", tableController.update);
exports.deleteCategory = bind("categories", tableController.remove);
