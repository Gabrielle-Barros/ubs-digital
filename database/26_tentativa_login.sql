CREATE TABLE tentativa_login (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    usuario_id BIGINT
        REFERENCES usuarios(id),

    identificador_informado VARCHAR(150) NOT NULL,

    sucesso BOOLEAN NOT NULL,

    ip_origem INET,

    motivo VARCHAR(50),

    tentada_em TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_tentativa_login_usuario_data
    ON tentativa_login (usuario_id, tentada_em);

CREATE INDEX idx_tentativa_login_identificador_data
    ON tentativa_login (identificador_informado, tentada_em);

CREATE INDEX idx_tentativa_login_ip_data
    ON tentativa_login (ip_origem, tentada_em);
    