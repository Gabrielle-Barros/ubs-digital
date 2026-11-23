
-- UBS Digital
-- Tabela: usuarios
-- Armazena as contas de acesso ao sistema.

CREATE TABLE usuarios (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    pessoa_id BIGINT NOT NULL UNIQUE,
    email VARCHAR(150) NOT NULL,
    telefone VARCHAR(20) NOT NULL,
    senha_hash TEXT NOT NULL,
    ativo BOOLEAN NOT NULL DEFAULT TRUE,
    criado_em TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_usuarios_pessoa
        FOREIGN KEY (pessoa_id)
        REFERENCES pessoa (id)
);

CREATE UNIQUE INDEX uq_usuarios_email
    ON usuarios (LOWER(email));
