-- BLOCO 5: Dados de exemplo, atualizações e consultas de teste
USE app_medicamentos;
INSERT INTO termo_versao (tipo, versao, texto, vigente_desde) VALUES
('termos_uso', '1.0', '[TEXTO DOS TERMOS DE USO]', '2026-11-18'),
('politica_privacidade', '1.0', '[TEXTO DA POLÍTICA DE PRIVACIDADE]', '2026-11-18');
INSERT INTO usuario (nome, email, senha_hash, data_nascimento) VALUES
('Usuário Teste', 'teste@exemplo.com', 'HASH_DE_EXEMPLO_1', '1950-05-10'),
('Cuidador Teste', 'cuidador@exemplo.com', 'HASH_DE_EXEMPLO_2', '1985-03-22');
INSERT INTO consentimento (usuario_id, termo_versao_id, finalidade) VALUES
(1, 1, 'tratamento_dados_saude'),
(1, 1, 'notificacoes');
INSERT INTO preferencia_usuario (usuario_id, tamanho_fonte, alto_contraste)
VALUES (1, 'grande', TRUE);
INSERT INTO medicamento (usuario_id, nome, forma, dose, observacao, data_inicio,
estoque_atual, estoque_minimo) VALUES
(1, 'Losartana', 'comprimido', '50 mg', 'após o café', '2026-11-01', 30, 7),
(1, 'Metformina', 'comprimido', '500 mg', 'no almoço', '2026-11-01', 6, 10),
(1, 'Vitamina D', 'capsula', '2000 UI', 'no jantar', '2026-11-01', 40, 7);
INSERT INTO horario_medicamento (medicamento_id, horario) VALUES
(1, '08:00:00'), (2, '13:00:00'), (3, '20:00:00');
INSERT INTO registro_dose (horario_id, data_prevista) VALUES
(1, '2026-11-18 08:00:00'),
(2, '2026-11-18 13:00:00'),
(3, '2026-11-18 20:00:00');
-- Usuário marca a dose das 08:00 como tomada
UPDATE registro_dose
SET status = 'tomada', data_registro = '2026-11-18 08:10:00'
WHERE id = 1;
INSERT INTO log_auditoria (tabela, registro_id, acao, usuario_id, descricao,
dados_depois)
VALUES ('registro_dose', 1, 'UPDATE', 1, 'Dose marcada como tomada',
'status=tomada');
-- CONSULTAS DE TESTE
-- 1) Doses do dia com nome do remédio (JOIN)
SELECT m.nome AS medicamento, m.dose, r.data_prevista, r.status
FROM registro_dose r
INNER JOIN horario_medicamento h ON r.horario_id = h.id
INNER JOIN medicamento m ON h.medicamento_id = m.id
WHERE m.usuario_id = 1
ORDER BY r.data_prevista;
-- 2) Quantas doses de cada status (GROUP BY)
SELECT status, COUNT(*) AS total
FROM registro_dose
GROUP BY status;
-- 3) Medicamentos com estoque abaixo do mínimo
SELECT nome, estoque_atual, estoque_minimo
FROM medicamento
WHERE estoque_atual < estoque_minimo;
-- 4) Usuários e quantidade de medicamentos, inclusive quem não tem (LEFT JOIN)
SELECT u.nome, COUNT(m.id) AS total_medicamentos
FROM usuario u
LEFT JOIN medicamento m ON u.id = m.usuario_id
GROUP BY u.nome;
-- 5) Consentimentos ativos (não revogados)
SELECT u.nome, c.finalidade, c.concedido_em
FROM consentimento c
INNER JOIN usuario u ON c.usuario_id = u.id
WHERE c.revogado_em IS NULL;
-- 6) Últimos registros de auditoria
SELECT * FROM log_auditoria ORDER BY data_hora DESC LIMIT 5;
-- Tylenol: 2 comprimidos, às 07:30 e às 08:00 (como no card do Figma)
INSERT INTO medicamento (usuario_id, nome, forma, dose, quantidade_por_dose,
                         data_inicio, estoque_atual, estoque_minimo)
VALUES (1, 'Tylenol', 'comprimido', '500 mg', 2, '2026-11-01', 30, 10);

SET @tylenol = LAST_INSERT_ID();

INSERT INTO horario_medicamento (medicamento_id, horario)
VALUES (@tylenol, '07:30:00'), (@tylenol, '08:00:00');

INSERT INTO registro_dose (horario_id, data_prevista)
SELECT id, CONCAT('2026-11-18 ', horario)
FROM horario_medicamento
WHERE medicamento_id = @tylenol;
