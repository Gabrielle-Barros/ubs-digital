CREATE TABLE recuperacao_senha (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    usuario_id BIGINT NOT NULL
        REFERENCES usuarios(id),

    token_hash VARCHAR(255) NOT NULL UNIQUE,

    status VARCHAR(20) NOT NULL DEFAULT 'PENDENTE',

    solicitada_em TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    expira_em TIMESTAMPTZ NOT NULL,

    utilizada_em TIMESTAMPTZ,

    ip_origem INET,

    CONSTRAINT ck_recuperacao_senha_status
        CHECK (
            status IN (
                'PENDENTE',
                'UTILIZADO',
                'EXPIRADO',
                'CANCELADO'
            )
        ),

    CONSTRAINT ck_recuperacao_senha_expiracao
        CHECK (expira_em > solicitada_em),

    CONSTRAINT ck_recuperacao_senha_utilizacao
        CHECK (
            (status = 'UTILIZADO' AND utilizada_em IS NOT NULL)
            OR
            (status <> 'UTILIZADO' AND utilizada_em IS NULL)
        )
);

CREATE INDEX idx_recuperacao_senha_usuario
    ON recuperacao_senha (usuario_id, solicitada_em);

CREATE INDEX idx_recuperacao_senha_status_expiracao
    ON recuperacao_senha (status, expira_em);
    