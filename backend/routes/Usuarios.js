const express = require("express");
const router = express.Router();
const usuariosController = require("../controllers/usuariosController");

// Listar usuarios con búsqueda opcional
router.get("/", usuariosController.listarUsuarios);

// Obtener cupos de un usuario
router.get("/:id/cupos", usuariosController.obtenerCuposUsuario);

module.exports = router;
