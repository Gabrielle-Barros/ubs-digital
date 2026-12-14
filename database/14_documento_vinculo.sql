CREATE TABLE documento_vinculo (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    solicitacao_vinculo_id BIGINT NOT NULL
        REFERENCES solicitacao_vinculo(id),

    tipo_documento VARCHAR(60) NOT NULL,

    referencia_arquivo VARCHAR(500) NOT NULL,

    status VARCHAR(20) NOT NULL DEFAULT 'PENDENTE',

    substitui_documento_id BIGINT
        REFERENCES documento_vinculo(id),

    motivo_recusa TEXT,

    analisado_por_usuario_id BIGINT
        REFERENCES usuarios(id),

    analisado_em TIMESTAMPTZ,

    criado_em TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT ck_documento_vinculo_status
        CHECK (
            status IN ('PENDENTE', 'ACEITO', 'RECUSADO')
        )
);