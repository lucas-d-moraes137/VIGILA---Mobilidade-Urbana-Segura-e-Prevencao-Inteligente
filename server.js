// API da Gestão Integrada  ·  node server.js
const express = require("express");
const cors = require("cors");
const mysql = require("mysql2/promise");

const pool = mysql.createPool({
  host: process.env.DB_HOST || "localhost",
  user: process.env.DB_USER || "root",
  password: process.env.DB_PASSWORD || "SUA_SENHA_AQUI",
  database: process.env.DB_NAME || "gestao_integrada",
  waitForConnections: true,
  connectionLimit: 10,
});

const app = express();
app.use(cors());

const q = (sql) => async (_req, res) => {
  try { const [rows] = await pool.query(sql); res.json(rows); }
  catch (e) { console.error(e.message); res.status(500).json({ erro: e.message }); }
};

app.get("/escolas", async (req, res) => {
  const ano = req.query.ano === "2022" ? "2022" : "2023"; // whitelist
  try {
    const [rows] = await pool.query(
      `SELECT rpa, cod_escola, escola, bairro, qtd_alunos, qtd_professores,
              escola_climatizada, biblioteca, sala_recurso, quadra_coberta, latitude, longitude
         FROM unidades_ensino_municipal_${ano}`);
    res.json(rows);
  } catch (e) { console.error(e.message); res.status(500).json({ erro: e.message }); }
});

app.get("/saude", q(
  `SELECT tipo_unidade, nome_oficial, rpa, distrito_sanitario, bairro, tipo_servico, latitude, longitude
     FROM rede_atencao_saude_recife`));

app.get("/cras", q(
  `SELECT q0_1, q0_6, q1, latitude, longitude FROM censo_suas_2024_cras_dados_gerais`));

app.get("/", (_req, res) => res.send("API Gestão Integrada no ar"));

const PORT = process.env.PORT || 3001;
app.listen(PORT, "0.0.0.0", () => console.log(`API em http://0.0.0.0:${PORT}`));
