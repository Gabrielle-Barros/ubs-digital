CREATE TABLE usuario_ubs (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    usuario_id BIGINT NOT NULL
        REFERENCES usuarios(id),

    ubs_id BIGINT NOT NULL
        REFERENCES ubs(id),

    perfil VARCHAR(20) NOT NULL,

    ativo BOOLEAN NOT NULL DEFAULT TRUE,

    criado_por_usuario_id BIGINT
        REFERENCES usuarios(id),

    criado_em TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT ck_usuario_ubs_perfil
        CHECK (
            perfil IN ('ATENDENTE', 'ADMINISTRADOR')
        ),

    CONSTRAINT uq_usuario_ubs
        UNIQUE (usuario_id, ubs_id)
);
