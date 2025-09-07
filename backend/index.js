const express = require("express");
const cors = require("cors");
const usuariosRoutes = require("./routes/usuarios");
const cuposRoutes = require("./routes/cupos");

const app = express();
app.use(cors());
app.use(express.json());

app.use("/usuarios", usuariosRoutes);
app.use("/cupos", cuposRoutes);

const PORT = 3000;
app.listen(PORT, () =>
  console.log(`Servidor corriendo en http://localhost:${PORT}`)
);
