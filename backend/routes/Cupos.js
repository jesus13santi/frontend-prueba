const express = require("express");
const router = express.Router();
const cuposController = require("../controllers/cuposController");

// Detalle de un cupo
router.get("/:id", cuposController.detalleCupo);

// Historial de recargas de un cupo
router.get("/:id/recargas", cuposController.historialRecargas);

module.exports = router;
