CREATE TABLE notificacao (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    destinatario_usuario_id BIGINT NOT NULL
        REFERENCES usuarios(id),

    agendamento_id BIGINT
        REFERENCES agendamento(id),

    tipo VARCHAR(40) NOT NULL,

    status VARCHAR(20) NOT NULL DEFAULT 'PENDENTE',

    assunto VARCHAR(150),

    mensagem TEXT,

    criada_em TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    enviada_em TIMESTAMPTZ,

    CONSTRAINT ck_notificacao_tipo
        CHECK (
            tipo IN (
                'CONFIRMACAO_AGENDAMENTO',
                'LEMBRETE_24H',
                'CANCELAMENTO',
                'OCORRENCIA'
            )
        ),

    CONSTRAINT ck_notificacao_status
        CHECK (
            status IN ('PENDENTE', 'ENVIADA', 'FALHA')
        )
);

CREATE INDEX idx_notificacao_destinatario
    ON notificacao (destinatario_usuario_id, criada_em);

CREATE INDEX idx_notificacao_agendamento
    ON notificacao (agendamento_id);
    