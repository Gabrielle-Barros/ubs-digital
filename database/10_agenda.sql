CREATE TABLE agenda (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    ubs_servico_id BIGINT NOT NULL
        REFERENCES ubs_servico(id),
    profissional_servico_id BIGINT
        REFERENCES profissional_servico(id),
    data DATE NOT NULL,
    turno VARCHAR(20) NOT NULL,
    tipo_agenda VARCHAR(30) NOT NULL DEFAULT 'GERAL',
    ativa BOOLEAN NOT NULL DEFAULT TRUE,
    criado_em TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT ck_agenda_turno
        CHECK (turno IN ('MANHA', 'TARDE', 'NOITE')),

    CONSTRAINT ck_agenda_tipo
        CHECK (tipo_agenda IN ('GERAL', 'EXCLUSIVA_GESTANTES'))
);