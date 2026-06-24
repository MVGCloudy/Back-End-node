const tableController = require("./tableController");

function bind(table, handler) {
  return (req, res, next) => {
    req.params.table = table;
    return handler(req, res, next);
  };
}

exports.getFavorites = bind("favorites", tableController.getAll);
exports.addFavorite = bind("favorites", tableController.create);
exports.getFavoriteById = bind("favorites", tableController.getById);
exports.updateFavorite = bind("favorites", tableController.update);
exports.deleteFavorite = bind("favorites", tableController.remove);
