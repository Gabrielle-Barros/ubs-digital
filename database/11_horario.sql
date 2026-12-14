CREATE TABLE horario (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    agenda_id BIGINT NOT NULL REFERENCES agenda(id),
    hora_inicio TIME NOT NULL,
    hora_fim TIME NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'DISPONIVEL',
    criado_em TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT ck_horario_periodo
        CHECK (hora_fim > hora_inicio),

    CONSTRAINT ck_horario_status
        CHECK (status IN ('DISPONIVEL', 'OCUPADO', 'BLOQUEADO'))
);