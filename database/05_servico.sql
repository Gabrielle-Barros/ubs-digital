-- UBS Digital
-- Tabela: servico
-- Catálogo central de serviços disponíveis no sistema.

CREATE TABLE servico (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome VARCHAR(120) NOT NULL UNIQUE,
    descricao TEXT,
    ativo BOOLEAN NOT NULL DEFAULT TRUE,
    criado_em TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
-- Cadastro dos serviços iniciais
-- ON CONFLICT evita duplicar serviços já cadastrados.

INSERT INTO servico (nome, descricao)
VALUES
    ('Consulta médica', 'Atendimento médico na unidade de saúde.'),
    ('Consulta de enfermagem', 'Atendimento realizado por profissional de enfermagem.'),
    ('Atendimento odontológico', 'Atendimento odontológico na unidade de saúde.'),
    ('Vacinação', 'Serviços de vacinação.'),
    ('Coleta de exames', 'Coleta de exames conforme disponibilidade da unidade.'),
    ('Pré-natal', 'Acompanhamento de saúde durante a gestação.')
ON CONFLICT (nome) DO NOTHING;