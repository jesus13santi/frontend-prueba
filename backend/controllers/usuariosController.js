const pool = require("../db");

exports.listarUsuarios = async (req, res) => {
  try {
    const { nombre } = req.query;
    let query = "SELECT * FROM usuarios";
    let params = [];

    if (nombre) {
      query += " WHERE nombre LIKE ?";
      params.push(`%${nombre}%`);
    }

    const [usuarios] = await pool.query(query, params);
    res.json(usuarios);
  } catch (err) {
    console.error("❌ Error en /usuarios:", err.message);
    res.status(500).json({ error: "Error en el servidor" });
  }
};

exports.obtenerCuposUsuario = async (req, res) => {
  const { id } = req.params;
  try {
    const [usuario] = await pool.query(
      "SELECT id, nombre, mail FROM usuarios WHERE id = ?",
      [id]
    );

    if (usuario.length === 0)
      return res.status(404).json({ error: "Usuario no encontrado" });

    const [cupos] = await pool.query(
      `SELECT c.id, c.numero_movil, c.saldo, c.plataforma, p.nombre AS plan
       FROM cupos c
       LEFT JOIN planes p ON c.plan_id = p.id
       WHERE c.usuario_id = ?`,
      [id]
    );

    res.json(cupos);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: "Error al obtener cupos" });
  }
};
