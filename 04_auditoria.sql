-- BLOCO 4: Auditoria (quem fez o quê, quando, valor antigo e novo)
USE app_medicamentos;
CREATE TABLE log_auditoria (
id BIGINT PRIMARY KEY AUTO_INCREMENT,
tabela VARCHAR(60) NOT NULL,
registro_id BIGINT NOT NULL,
acao VARCHAR(10) NOT NULL CHECK (acao IN ('INSERT','UPDATE','DELETE')),
usuario_id INT, -- quem fez a ação no app (NULL
= sistema)
descricao VARCHAR(255),
dados_antes TEXT,
dados_depois TEXT,
data_hora DATETIME DEFAULT CURRENT_TIMESTAMP,
INDEX idx_aud_tabela (tabela, registro_id),
INDEX idx_aud_data (data_hora)
);
-- O app registra cada ação sensível assim (exemplos):
-- INSERT INTO log_auditoria (tabela, registro_id, acao, usuario_id, descricao,
dados_depois)
-- VALUES ('registro_dose', 1, 'UPDATE', 1, 'Dose marcada como tomada',
'status=tomada');
--
-- INSERT INTO log_auditoria (tabela, registro_id, acao, usuario_id, descricao)
-- VALUES ('consentimento', 3, 'UPDATE', 1, 'Consentimento revogado pelo
titular');
-- EXTRA (vai além do conteúdo das aulas): trigger que registra automaticamente.
-- DELIMITER //
-- CREATE TRIGGER trg_dose_auditoria AFTER UPDATE ON registro_dose
-- FOR EACH ROW
-- INSERT INTO log_auditoria (tabela, registro_id, acao, dados_antes,
dados_depois)
-- VALUES ('registro_dose', NEW.id, 'UPDATE',
-- CONCAT('status=', OLD.status), CONCAT('status=', NEW.status)) //
-- DELIMITER;
