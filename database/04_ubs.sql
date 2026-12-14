-- UBS Digital
-- Tabela: ubs
-- Armazena os dados cadastrais das Unidades Básicas de Saúde.

CREATE TABLE ubs (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    logradouro VARCHAR(150) NOT NULL,
    numero VARCHAR(20),
    complemento VARCHAR(100),
    bairro VARCHAR(100) NOT NULL,
    municipio VARCHAR(100) NOT NULL,
    uf CHAR(2) NOT NULL,
    cep CHAR(8) NOT NULL,
    telefone VARCHAR(20),
    ativo BOOLEAN NOT NULL DEFAULT TRUE,
    criado_em TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT ck_ubs_uf
        CHECK (uf ~ '^[A-Z]{2}$'),

    CONSTRAINT ck_ubs_cep
        CHECK (cep ~ '^[0-9]{8}$')
);

-- Cadastro da UBS piloto

INSERT INTO ubs (
    nome,
    logradouro,
    numero,
    bairro,
    municipio,
    uf,
    cep
)
VALUES (
    'UBS Nova União',
    'Rua João Francisco Alves',
    's/n',
    'Mangabeira',
    'João Pessoa',
    'PB',
    '58057590'
);
