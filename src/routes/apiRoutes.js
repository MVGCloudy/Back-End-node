const express = require("express");
const tableController = require("../controllers/tableController");

const router = express.Router();

const tables = [
  "customers",
  "categories",
  "products",
  "carts",
  "favorites",
  "orders",
  "order_items",
  "reviews",
  "banner_promos",
];

function setTable(table) {
  return (req, res, next) => {
    req.params.table = table;
    next();
  };
}

tables.forEach((table) => {
  router.get(`/${table}`, setTable(table), tableController.getAll);
  router.get(`/${table}/:id`, setTable(table), tableController.getById);
  router.post(`/${table}`, setTable(table), tableController.create);
  router.put(`/${table}/:id`, setTable(table), tableController.update);
  router.delete(`/${table}/:id`, setTable(table), tableController.remove);
});

router.get("/banner-promos", setTable("banner_promos"), tableController.getAll);
router.get(
  "/banner-promos/:id",
  setTable("banner_promos"),
  tableController.getById,
);
router.post(
  "/banner-promos",
  setTable("banner_promos"),
  tableController.create,
);
router.put(
  "/banner-promos/:id",
  setTable("banner_promos"),
  tableController.update,
);
router.delete(
  "/banner-promos/:id",
  setTable("banner_promos"),
  tableController.remove,
);

router.get("/:table", tableController.getAll);
router.get("/:table/:id", tableController.getById);
router.post("/:table", tableController.create);
router.put("/:table/:id", tableController.update);
router.delete("/:table/:id", tableController.remove);

module.exports = router;
