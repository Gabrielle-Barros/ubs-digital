CREATE TABLE sessao_usuario (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    usuario_id BIGINT NOT NULL
        REFERENCES usuarios(id),

    token_hash VARCHAR(255) NOT NULL UNIQUE,

    status VARCHAR(20) NOT NULL DEFAULT 'ATIVA',

    ip_origem INET,

    dispositivo TEXT,

    criada_em TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    ultima_atividade_em TIMESTAMPTZ,

    expira_em TIMESTAMPTZ NOT NULL,

    encerrada_em TIMESTAMPTZ,

    motivo_encerramento VARCHAR(40),

    CONSTRAINT ck_sessao_usuario_status
        CHECK (status IN ('ATIVA', 'ENCERRADA', 'EXPIRADA')),

    CONSTRAINT ck_sessao_usuario_expiracao
        CHECK (expira_em > criada_em),

    CONSTRAINT ck_sessao_usuario_encerramento
        CHECK (
            (status = 'ATIVA' AND encerrada_em IS NULL)
            OR
            (status IN ('ENCERRADA', 'EXPIRADA') AND encerrada_em IS NOT NULL)
        )
);

CREATE INDEX idx_sessao_usuario_ativa
    ON sessao_usuario (usuario_id, status);

CREATE INDEX idx_sessao_usuario_expiracao
    ON sessao_usuario (expira_em);
    