CREATE TABLE responsavel_paciente (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    usuario_id BIGINT NOT NULL
        REFERENCES usuarios(id),

    paciente_id BIGINT NOT NULL
        REFERENCES paciente(id),

    solicitacao_vinculo_id BIGINT NOT NULL UNIQUE
        REFERENCES solicitacao_vinculo(id),

    ativo BOOLEAN NOT NULL DEFAULT TRUE,

    aprovado_em TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    revogado_por_usuario_id BIGINT
        REFERENCES usuarios(id),

    revogado_em TIMESTAMPTZ,

    motivo_revogacao TEXT,

    criado_em TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE UNIQUE INDEX uq_responsavel_paciente_ativo
    ON responsavel_paciente (usuario_id, paciente_id)
    WHERE ativo = TRUE;