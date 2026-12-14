
-- UBS Digital
-- Tabela: profissional
-- Cadastro centralizado dos profissionais de saúde.

CREATE TABLE profissional (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    conselho VARCHAR(30),
    numero_registro VARCHAR(30),
    especialidade VARCHAR(100),
    ativo BOOLEAN NOT NULL DEFAULT TRUE,
    criado_em TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
