const tableController = require("./tableController");

function bind(table, handler) {
  return (req, res, next) => {
    req.params.table = table;
    return handler(req, res, next);
  };
}

exports.getReviews = bind("reviews", tableController.getAll);
exports.createReview = bind("reviews", tableController.create);
exports.getReviewById = bind("reviews", tableController.getById);
exports.updateReview = bind("reviews", tableController.update);
exports.deleteReview = bind("reviews", tableController.remove);
