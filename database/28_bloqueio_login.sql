CREATE TABLE bloqueio_login (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    usuario_id BIGINT
        REFERENCES usuarios(id),

    identificador_informado VARCHAR(150) NOT NULL,

    ip_origem INET,

    motivo VARCHAR(100) NOT NULL DEFAULT 'CINCO_TENTATIVAS_FALHAS',

    iniciado_em TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    expira_em TIMESTAMPTZ NOT NULL,

    encerrado_em TIMESTAMPTZ,

    status VARCHAR(20) NOT NULL DEFAULT 'ATIVO',

    CONSTRAINT ck_bloqueio_login_status
        CHECK (status IN ('ATIVO', 'EXPIRADO', 'ENCERRADO')),

    CONSTRAINT ck_bloqueio_login_expiracao
        CHECK (expira_em > iniciado_em),

    CONSTRAINT ck_bloqueio_login_encerramento
        CHECK (
            (status = 'ATIVO' AND encerrado_em IS NULL)
            OR
            (status IN ('EXPIRADO', 'ENCERRADO') AND encerrado_em IS NOT NULL)
        )
);

CREATE INDEX idx_bloqueio_login_usuario
    ON bloqueio_login (usuario_id, status);

CREATE INDEX idx_bloqueio_login_identificador
    ON bloqueio_login (identificador_informado, status);

CREATE INDEX idx_bloqueio_login_expiracao
    ON bloqueio_login (expira_em);
    