
-- UBS Digital
-- Tabela: profissional_servico
-- Define os serviços para os quais cada profissional está habilitado
-- em determinada UBS.

CREATE TABLE profissional_servico (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    profissional_ubs_id BIGINT NOT NULL
        REFERENCES profissional_ubs(id),
    ubs_servico_id BIGINT NOT NULL
        REFERENCES ubs_servico(id),
    ativo BOOLEAN NOT NULL DEFAULT TRUE,
    criado_em TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT uq_profissional_servico
        UNIQUE (profissional_ubs_id, ubs_servico_id)
);
