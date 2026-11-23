
-- UBS Digital
-- Tabela: pessoa
-- Armazena os dados básicos de identificação.

CREATE TABLE pessoa (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome_completo VARCHAR(150) NOT NULL,
    cpf VARCHAR(11) NOT NULL UNIQUE,
    data_nascimento DATE NOT NULL,
    criado_em TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT ck_pessoa_cpf
        CHECK (cpf ~ '^[0-9]{11}$')
);
