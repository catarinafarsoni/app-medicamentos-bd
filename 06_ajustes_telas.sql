-- BLOCO 6: Ajustes para cobrir todas as telas do protótipo
-- Rodar depois dos blocos 01 a 05.
USE app_medicamentos;

-- Tela "Alerta de dose": o botão "Adiar 10 minutos" precisa guardar até quando a dose foi adiada
ALTER TABLE registro_dose
  ADD COLUMN adiada_ate DATETIME;

-- Tela "Login": o link "Esqueci minha senha" precisa de um pedido de recuperação
CREATE TABLE recuperacao_senha (
  id INT PRIMARY KEY AUTO_INCREMENT,
  usuario_id INT NOT NULL,
  token_hash VARCHAR(255) NOT NULL,              -- guardar apenas o hash do código enviado
  criado_em DATETIME DEFAULT CURRENT_TIMESTAMP,
  expira_em DATETIME NOT NULL,
  usado_em DATETIME,
  FOREIGN KEY (usuario_id) REFERENCES usuario(id) ON DELETE CASCADE
);

-- CONSULTAS DAS TELAS

-- Tela "Histórico" (Semana): porcentagem de doses tomadas por dia
SELECT DATE(r.data_prevista) AS dia,
       COUNT(*) AS total_doses,
       SUM(r.status = 'tomada') AS doses_tomadas,
       ROUND(SUM(r.status = 'tomada') / COUNT(*) * 100) AS adesao_pct
FROM registro_dose r
INNER JOIN horario_medicamento h ON r.horario_id = h.id
INNER JOIN medicamento m ON h.medicamento_id = m.id
WHERE m.usuario_id = 1
  AND r.data_prevista BETWEEN '2026-11-12' AND '2026-11-18 23:59:59'
GROUP BY DATE(r.data_prevista)
ORDER BY dia;

-- Tela "Histórico" (Mês): mude o intervalo de datas para o mês inteiro
-- e agrupe por semana ou some tudo para o percentual geral.

-- Tela "Corrigir meus dados": atualiza o dado e registra na auditoria
-- UPDATE usuario SET email = 'novo@exemplo.com' WHERE id = 1;
-- INSERT INTO log_auditoria (tabela, registro_id, acao, usuario_id, descricao)
-- VALUES ('usuario', 1, 'UPDATE', 1, 'Usuário corrigiu o e-mail');

-- Tela "Exportar meus dados": registra o pedido do titular
-- INSERT INTO solicitacao_titular (usuario_id, tipo, descricao)
-- VALUES (1, 'portabilidade', 'Exportação de dados pelo app');
