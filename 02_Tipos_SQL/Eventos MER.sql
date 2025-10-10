CREATE TABLE palestrantes (
	id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    especialidade VARCHAR(20) NOT NULL,
    email VARCHAR(100) NOT NULL
);

CREATE TABLE eventos (
	id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    titulo VARCHAR(100) NOT NULL,
    data_evento DATE NOT NULL,
    local VARCHAR(100) NOT NULL,
    capacidade INT NOT NULL,
    palestrante_id INT
);

CREATE TABLE inscricoes (
	id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    evento_id INT NOT NULL,
    nome_participante VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
	data_inscricao TIMESTAMP NOT NULL,
    presente TINYINT(1)
);
-- Relacionamento entre tabela eventos e tabela palestrantes
ALTER TABLE eventos 
ADD CONSTRAINT fk_eventos_palestrantes 
FOREIGN KEY (palestrante_id) REFERENCES palestrantes(id);

-- Incluindo campo de relacionamento
ALTER TABLE `eventos_db`.`inscricoes` 
ADD COLUMN `evento_id` INT NOT NULL;

-- Relacionamento entre tabela incricoes e tabela eventos
ALTER TABLE inscricoes 
ADD CONSTRAINT fk_inscricoes_eventos
FOREIGN KEY (evento_id) REFERENCES eventos(id);

-- Inserindo palestrantes 
INSERT INTO palestrantes (nome, especialidade, email)
VALUE ('Maria Silva', 'especialista em Inteligência Artificial', 'maria@exemplo.com');

INSERT INTO palestrantes (nome, especialidade, email)
VALUE ('João Santos', 'especialista em Marketing Digital', 'joao@exemplo.com');

-- Inserindo eventos
INSERT INTO eventos (titulo,data_evento,local,capacidade,palestrante_id)
VALUE ('Workshop de IA','23-11-15','Auditório Principal',100,1);

INSERT INTO eventos (titulo,data_evento,local,capacidade,palestrante_id)
VALUE ('Conferência de Marketing','23-12-10','Sala de Convenções',200,2);

-- Inserindo incricoes
INSERT INTO inscricoes (nome_participante,email,evento_id)
VALUE ('Carlos Oliveira','carlos@email.com',1);

INSERT INTO inscricoes (nome_participante,email,evento_id)
VALUE ('Ana Souza','ana@email.com',1);

INSERT INTO inscricoes (nome_participante,email,evento_id)
VALUE ('Bruno Lima','bruno@email.com',2);





