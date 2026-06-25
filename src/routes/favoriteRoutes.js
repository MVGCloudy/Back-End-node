const express = require("express");
const favoriteController = require("../controllers/favoriteController");

const router = express.Router();

router.get("/", favoriteController.getFavorites);
router.post("/", favoriteController.addFavorite);
router.delete("/", favoriteController.deleteFavoriteForUser);
router.get("/:id", favoriteController.getFavoriteById);
router.put("/:id", favoriteController.updateFavorite);
router.delete("/:id", favoriteController.deleteFavorite);

module.exports = router;
