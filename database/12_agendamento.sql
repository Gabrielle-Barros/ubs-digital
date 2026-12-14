CREATE TABLE agendamento (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    horario_id BIGINT NOT NULL
        REFERENCES horario(id),

    solicitante_usuario_id BIGINT NOT NULL
        REFERENCES usuarios(id),

    paciente_id BIGINT NOT NULL
        REFERENCES paciente(id),

    status VARCHAR(30) NOT NULL DEFAULT 'CONFIRMADO',

    criado_em TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    atualizado_em TIMESTAMPTZ,

    CONSTRAINT ck_agendamento_status
        CHECK (
            status IN (
                'CONFIRMADO',
                'CANCELADO_CIDADAO',
                'CANCELADO_OCORRENCIA',
                'CONCLUIDO',
                'NAO_COMPARECEU'
            )
        )
);

CREATE UNIQUE INDEX uq_agendamento_horario_ativo
    ON agendamento (horario_id)
    WHERE status = 'CONFIRMADO';