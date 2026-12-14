
-- UBS Digital
-- Tabela: profissional_ubs
-- Vincula profissionais às unidades de saúde.

CREATE TABLE profissional_ubs (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    profissional_id BIGINT NOT NULL REFERENCES profissional(id),
    ubs_id BIGINT NOT NULL REFERENCES ubs(id),
    ativo BOOLEAN NOT NULL DEFAULT TRUE,
    criado_em TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT uq_profissional_ubs
        UNIQUE (profissional_id, ubs_id)
);
