CREATE TABLE solicitacao_vinculo (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    solicitante_usuario_id BIGINT NOT NULL
        REFERENCES usuarios(id),

    paciente_id BIGINT NOT NULL
        REFERENCES paciente(id),

    tipo_vinculo VARCHAR(40) NOT NULL,

    status VARCHAR(20) NOT NULL DEFAULT 'PENDENTE',

    motivo_rejeicao TEXT,

    analisado_por_usuario_id BIGINT
        REFERENCES usuarios(id),

    ubs_analise_id BIGINT
        REFERENCES ubs(id),

    solicitado_em TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    analisado_em TIMESTAMPTZ,

    CONSTRAINT ck_solicitacao_vinculo_status
        CHECK (
            status IN (
                'PENDENTE',
                'APROVADA',
                'REJEITADA',
                'CANCELADA'
            )
        )
);