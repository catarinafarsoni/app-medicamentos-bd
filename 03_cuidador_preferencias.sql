-- BLOCO 3: Cuidador (com consentimento) e preferências de acessibilidade/notificação
USE app_medicamentos;

CREATE TABLE cuidador_vinculo (
  id INT PRIMARY KEY AUTO_INCREMENT,
  paciente_id INT NOT NULL,
  cuidador_id INT NOT NULL,
  status VARCHAR(15) NOT NULL DEFAULT 'pendente'
    CHECK (status IN ('pendente','ativo','revogado')),
  consentimento_id BIGINT,                       -- consentimento do paciente
  criado_em DATETIME DEFAULT CURRENT_TIMESTAMP,
  revogado_em DATETIME,
  FOREIGN KEY (paciente_id) REFERENCES usuario(id) ON DELETE CASCADE,
  FOREIGN KEY (cuidador_id) REFERENCES usuario(id) ON DELETE CASCADE,
  FOREIGN KEY (consentimento_id) REFERENCES consentimento(id),
  CHECK (paciente_id <> cuidador_id),
  CONSTRAINT uq_vinculo UNIQUE (paciente_id, cuidador_id)
);

CREATE TABLE preferencia_usuario (
  usuario_id INT PRIMARY KEY,
  tamanho_fonte VARCHAR(15) DEFAULT 'normal'
    CHECK (tamanho_fonte IN ('normal','grande','muito_grande')),
  alto_contraste BOOLEAN DEFAULT FALSE,
  som_ativo BOOLEAN DEFAULT TRUE,
  vibracao_ativa BOOLEAN DEFAULT TRUE,
  tolerancia_atraso_min INT DEFAULT 30,          -- depois disso a dose vira 'perdida'
  silencio_inicio TIME,
  silencio_fim TIME,
  FOREIGN KEY (usuario_id) REFERENCES usuario(id) ON DELETE CASCADE
);
