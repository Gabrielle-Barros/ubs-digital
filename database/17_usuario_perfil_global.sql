CREATE TABLE usuario_perfil_global (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    usuario_id BIGINT NOT NULL UNIQUE
        REFERENCES usuarios(id),

    perfil VARCHAR(30) NOT NULL DEFAULT 'ADMINISTRADOR_GERAL',

    ativo BOOLEAN NOT NULL DEFAULT TRUE,

    criado_por_usuario_id BIGINT
        REFERENCES usuarios(id),

    criado_em TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT ck_usuario_perfil_global
        CHECK (perfil = 'ADMINISTRADOR_GERAL')
);
