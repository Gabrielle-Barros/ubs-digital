CREATE TABLE ocorrencia_agendamento (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    ocorrencia_id BIGINT NOT NULL
        REFERENCES ocorrencia(id),

    agendamento_id BIGINT NOT NULL
        REFERENCES agendamento(id),

    status_revisao VARCHAR(30) NOT NULL DEFAULT 'PENDENTE',

    analisado_por_usuario_id BIGINT
        REFERENCES usuarios(id),

    analisado_em TIMESTAMPTZ,

    notificacao_autorizada BOOLEAN NOT NULL DEFAULT FALSE,

    autorizada_por_usuario_id BIGINT
        REFERENCES usuarios(id),

    autorizada_em TIMESTAMPTZ,

    criado_em TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT ck_ocorrencia_agendamento_revisao
        CHECK (
            status_revisao IN (
                'PENDENTE',
                'CONFIRMADO_AFETADO',
                'DESCARTADO'
            )
        ),

    CONSTRAINT ck_ocorrencia_agendamento_autorizacao
        CHECK (
            (
                notificacao_autorizada = FALSE
                AND autorizada_por_usuario_id IS NULL
                AND autorizada_em IS NULL
            )
            OR
            (
                notificacao_autorizada = TRUE
                AND status_revisao = 'CONFIRMADO_AFETADO'
                AND autorizada_por_usuario_id IS NOT NULL
                AND autorizada_em IS NOT NULL
            )
        ),

    CONSTRAINT uq_ocorrencia_agendamento
        UNIQUE (ocorrencia_id, agendamento_id)
);

CREATE INDEX idx_ocorrencia_agendamento_ocorrencia
    ON ocorrencia_agendamento (ocorrencia_id);

CREATE INDEX idx_ocorrencia_agendamento_agendamento
    ON ocorrencia_agendamento (agendamento_id);
    