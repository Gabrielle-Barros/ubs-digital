CREATE TABLE notificacao_tentativa (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    notificacao_id BIGINT NOT NULL
        REFERENCES notificacao(id),

    canal VARCHAR(20) NOT NULL,

    destinatario VARCHAR(150) NOT NULL,

    status VARCHAR(20) NOT NULL DEFAULT 'PENDENTE',

    mensagem_erro TEXT,

    tentada_em TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT ck_notificacao_tentativa_canal
        CHECK (canal IN ('EMAIL', 'SMS')),

    CONSTRAINT ck_notificacao_tentativa_status
        CHECK (status IN ('PENDENTE', 'ENVIADA', 'FALHA'))
);

CREATE INDEX idx_notificacao_tentativa_notificacao
    ON notificacao_tentativa (notificacao_id, tentada_em);
    