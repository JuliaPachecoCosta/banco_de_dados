-- Resolução

-- Implementação SQL

-- 1. Criação do Banco de Dados

-- Criação do banco de dados
CREATE DATABASE eventos_db;

-- Seleciona o banco de dados
USE eventos_db;
-- 2. Criação das Tabelas

-- Tabela de palestrantes
CREATE TABLE palestrantes (
	id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    especialidade VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL
);


-- Tabela de eventos
CREATE TABLE eventos (
	id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    titulo VARCHAR(100) NOT NULL,
    data_evento DATE NOT NULL,
    local VARCHAR(100) NOT NULL,
    capacidade INT NOT NULL DEFAULT 50,
    palestrante_id INT NOT NULL
);


-- Tabela de inscrições
CREATE TABLE inscricoes (
	id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    evento_id INT NOT NULL,
    nome_participante VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
	data_inscricao TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    presente BOOLEAN DEFAULT FALSE
);
                                   -- Relacionamento entre evento e palestrante
ALTER TABLE eventos 
ADD CONSTRAINT fk_eventos_palestrantes 
FOREIGN KEY (palestrante_id) REFERENCES palestrantes(id);

                                -- Relacionamento entre incricoes e evento
ALTER TABLE inscricoes 
ADD CONSTRAINT fk_inscricoes_eventos
FOREIGN KEY (evento_id) REFERENCES eventos(id);


-- 3. Inserção de Dados Iniciais

                                                -- Inserir palestrantes
INSERT INTO palestrantes (nome, especialidade, email)
VALUE ('Maria Silva', 'especialista em Inteligência Artificial', 'maria@exemplo.com');

INSERT INTO palestrantes (nome, especialidade, email)
VALUE ('João Santos', 'especialista em Marketing Digital', 'joao@exemplo.com');

                                                  -- Inserir eventos
INSERT INTO eventos (titulo,data_evento,local,capacidade,palestrante_id)
VALUE ('Workshop de IA','23-11-15','Auditório Principal',100,1);

INSERT INTO eventos (titulo,data_evento,local,capacidade,palestrante_id)
VALUE ('Conferência de Marketing','23-12-10','Sala de Convenções',200,2);

                                                  -- Inserir algumas inscrições
INSERT INTO inscricoes (nome_participante,email,evento_id)
VALUE ('Carlos Oliveira','carlos@email.com',1);

INSERT INTO inscricoes (nome_participante,email,evento_id)
VALUE ('Ana Souza','ana@email.com',1);

INSERT INTO inscricoes (nome_participante,email,evento_id)
VALUE ('Bruno Lima','bruno@email.com',2);
