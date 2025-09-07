const pool = require("../db");

exports.detalleCupo = async (req, res) => {
  const { id } = req.params;
  try {
    const [rows] = await pool.query(
      `SELECT c.id, c.numero_movil, c.saldo, c.sms_disponibles, 
              c.minutos_disponibles, c.datos, c.tipo_datos, c.plataforma, c.fecha_corte,
              p.nombre AS plan_nombre, p.descripcion AS plan_descripcion, p.precio AS plan_precio, 
              p.datos_incluidos AS plan_datos,
              p.tipo_datos AS plan_tipo_datos,
              p.minutos_incluidos AS plan_minutos, p.sms_incluidos AS plan_sms
       FROM cupos c
       LEFT JOIN planes p ON c.plan_id = p.id
       WHERE c.id = ?`,
      [id]
    );

    if (rows.length === 0)
      return res.status(404).json({ error: "Cupo no encontrado" });

    const cupo = rows[0];
    res.json({
      id: cupo.id,
      numero_movil: cupo.numero_movil,
      saldo: cupo.saldo,
      sms_disponibles: cupo.sms_disponibles,
      minutos_disponibles: cupo.minutos_disponibles,
      datos: cupo.datos,
      tipoDatos: cupo.tipo_datos,
      plataforma: cupo.plataforma,
      fecha_corte: cupo.fecha_corte,
      plan: cupo.plan_nombre
        ? {
            nombre: cupo.plan_nombre,
            descripcion: cupo.plan_descripcion,
            precio: cupo.plan_precio,
            datos_incluidos: cupo.plan_datos,
            tipo_datos: cupo.plan_tipo_datos,
            minutos_incluidos: cupo.plan_minutos,
            sms_incluidos: cupo.plan_sms,
          }
        : null,
    });
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: "Error al obtener detalle del cupo" });
  }
};

exports.historialRecargas = async (req, res) => {
  const { id } = req.params;
  try {
    const [recargas] = await pool.query(
      `SELECT id, monto, fecha FROM recargas WHERE cupo_id = ? ORDER BY fecha DESC`,
      [id]
    );

    const [cupo] = await pool.query(
      "SELECT numero_movil FROM cupos WHERE id = ?",
      [id]
    );

    if (cupo.length === 0)
      return res.status(404).json({ error: "Cupo no encontrado" });

    res.json({
      cupo_id: id,
      numero_movil: cupo[0].numero_movil,
      recargas,
    });
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: "Error al obtener recargas" });
  }
};
