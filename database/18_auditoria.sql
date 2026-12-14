CREATE TABLE auditoria (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    usuario_id BIGINT
        REFERENCES usuarios(id),

    ubs_id BIGINT
        REFERENCES ubs(id),

    tipo_ator VARCHAR(20) NOT NULL,

    acao VARCHAR(100) NOT NULL,

    entidade VARCHAR(100) NOT NULL,

    registro_id BIGINT,

    detalhes JSONB,

    ip_origem INET,

    criado_em TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT ck_auditoria_tipo_ator
        CHECK (tipo_ator IN ('USUARIO', 'SISTEMA')),

    CONSTRAINT ck_auditoria_ator
        CHECK (
            (tipo_ator = 'USUARIO' AND usuario_id IS NOT NULL)
            OR
            (tipo_ator = 'SISTEMA' AND usuario_id IS NULL)
        )
);

CREATE INDEX idx_auditoria_usuario
    ON auditoria (usuario_id);

CREATE INDEX idx_auditoria_ubs_data
    ON auditoria (ubs_id, criado_em);

CREATE INDEX idx_auditoria_entidade_registro
    ON auditoria (entidade, registro_id);
    