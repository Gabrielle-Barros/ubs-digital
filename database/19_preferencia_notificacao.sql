CREATE TABLE preferencia_notificacao (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    usuario_id BIGINT NOT NULL
        REFERENCES usuarios(id),

    canal VARCHAR(20) NOT NULL,

    prioridade SMALLINT NOT NULL,

    autorizado BOOLEAN NOT NULL DEFAULT FALSE,

    contato_validado BOOLEAN NOT NULL DEFAULT FALSE,

    criado_em TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    atualizado_em TIMESTAMPTZ,

    CONSTRAINT ck_preferencia_canal
        CHECK (canal IN ('EMAIL', 'SMS')),

    CONSTRAINT ck_preferencia_prioridade
        CHECK (prioridade IN (1, 2)),

    CONSTRAINT uq_preferencia_usuario_canal
        UNIQUE (usuario_id, canal),

    CONSTRAINT uq_preferencia_usuario_prioridade
        UNIQUE (usuario_id, prioridade)
);
