
-- UBS Digital
-- Tabela: paciente
-- Vincula uma pessoa ao seu cadastro de paciente.

CREATE TABLE paciente (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    pessoa_id BIGINT NOT NULL UNIQUE,
    ativo BOOLEAN NOT NULL DEFAULT TRUE,
    criado_em TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_paciente_pessoa
        FOREIGN KEY (pessoa_id)
        REFERENCES pessoa (id)
);
