CREATE TABLE ocorrencia (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    ubs_id BIGINT NOT NULL
        REFERENCES ubs(id),

    profissional_ubs_id BIGINT
        REFERENCES profissional_ubs(id),

    abrangencia VARCHAR(20) NOT NULL,

    tipo VARCHAR(40) NOT NULL,

    descricao TEXT NOT NULL,

    status VARCHAR(20) NOT NULL DEFAULT 'ABERTA',

    registrada_por_usuario_id BIGINT NOT NULL
        REFERENCES usuarios(id),

    encerrada_por_usuario_id BIGINT
        REFERENCES usuarios(id),

    registrada_em TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    encerrada_em TIMESTAMPTZ,

    CONSTRAINT ck_ocorrencia_abrangencia
        CHECK (abrangencia IN ('UBS', 'PROFISSIONAL')),

    CONSTRAINT ck_ocorrencia_tipo
        CHECK (
            tipo IN (
                'FALTA_ENERGIA',
                'FALTA_AGUA',
                'PROBLEMA_ESTRUTURAL',
                'AUSENCIA_PROFISSIONAL',
                'OUTRO'
            )
        ),

    CONSTRAINT ck_ocorrencia_status
        CHECK (status IN ('ABERTA', 'EM_TRATAMENTO', 'ENCERRADA')),

    CONSTRAINT ck_ocorrencia_profissional
        CHECK (
            (abrangencia = 'UBS' AND profissional_ubs_id IS NULL)
            OR
            (abrangencia = 'PROFISSIONAL' AND profissional_ubs_id IS NOT NULL)
        )
);

CREATE INDEX idx_ocorrencia_ubs_status
    ON ocorrencia (ubs_id, status, registrada_em);

CREATE INDEX idx_ocorrencia_profissional
    ON ocorrencia (profissional_ubs_id);
    