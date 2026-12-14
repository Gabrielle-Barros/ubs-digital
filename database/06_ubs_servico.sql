CREATE TABLE ubs_servico (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    ubs_id BIGINT NOT NULL REFERENCES ubs(id),
    servico_id BIGINT NOT NULL REFERENCES servico(id),
    ativo BOOLEAN NOT NULL DEFAULT TRUE,
    criado_em TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT uq_ubs_servico UNIQUE (ubs_id, servico_id)
);
-- Serviços oferecidos pela UBS Nova União

INSERT INTO ubs_servico (ubs_id, servico_id)
SELECT
    u.id,
    s.id
FROM ubs u
CROSS JOIN servico s
WHERE u.nome = 'UBS Nova União'
ON CONFLICT (ubs_id, servico_id) DO NOTHING;