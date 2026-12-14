CREATE TABLE ocorrencia_horario (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    ocorrencia_id BIGINT NOT NULL
        REFERENCES ocorrencia(id),

    horario_id BIGINT NOT NULL
        REFERENCES horario(id),

    status_anterior VARCHAR(20) NOT NULL,

    bloqueado_em TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    liberado_por_usuario_id BIGINT
        REFERENCES usuarios(id),

    liberado_em TIMESTAMPTZ,

    CONSTRAINT ck_ocorrencia_horario_status_anterior
        CHECK (status_anterior IN ('DISPONIVEL', 'OCUPADO')),

    CONSTRAINT uq_ocorrencia_horario
        UNIQUE (ocorrencia_id, horario_id)
);

CREATE INDEX idx_ocorrencia_horario_ocorrencia
    ON ocorrencia_horario (ocorrencia_id);

CREATE INDEX idx_ocorrencia_horario_horario
    ON ocorrencia_horario (horario_id);
    