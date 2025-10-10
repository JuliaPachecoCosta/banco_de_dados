-- Operações CRUD

-- CREATE (C) - INSERT

-- Inserção de dados nas tabelas:

-- Inserindo categorias
INSERT INTO categorias (nome, descricao)
VALUE ('Ficção Científica', 'Livros que exploram conceitos cientificos');

INSERT INTO categorias (nome, descricao)
VALUES ('Romance','Narrativas centradas em relações amorosas');

-- Inserindo livros
INSERT INTO livros (titulo,isbn,ano,categoria_id)
VALUE ('Fundação', '9788576572664', 1951, 1);

INSERT INTO livros (titulo,isbn,ano,categoria_id)
VALUE ('Orgulho e Preconceito', '9788544001820', 1813, 2);

-- READ (R) - SELECT

-- Consultas ao banco de dados:

-- Selecionar todos os livros
SELECT * FROM livros;

SELECT Cat.nome, L.titulo
FROM livros AS L
JOIN categorias AS Cat
ON Cat.id = L.categoria_id

--Selecionar livros lançados a partir de 1950
SELECT * FROM livros
WHERE ano >= 1950
ORDER BY ano;
-- OU 
SELECT Cat.nome, L.titulo, L.ano
FROM livros AS L
JOIN categorias AS Cat
ON Cat.id = L.categoria_id
WHERE L.ano >= 1950;

-- Selecionar livros com informações de categoria
-- UPDATE (U)


-- Atualização de registros:

-- Atualizando o ano de um livro
UPDATE livros
SET ano = 1952
WHERE id = 1;

-- DELETE (D)

-- Exclusão de registros:

-- Removendo um livro específico
DELETE FROM livros
WHERE id = 1;

-- Exercício Extra - categoria

INSERT INTO categorias (nome, descricao)
VALUE ('Fantasia', 'Envolve elementos mágicos e mundos imaginários.');

INSERT INTO categorias (nome, descricao)
VALUE ('Suspense', 'Títulos que envolvem enigmas e tensão.');

INSERT INTO categorias (nome, descricao)
VALUE ('Religião', 'Títulos que envolvem enigmas e tensão.');

INSERT INTO categorias (nome, descricao)
VALUE ('Economia e Finanças', 'Discute dinheiro, investimentos e empreendedorismo.');

INSERT INTO categorias (nome, descricao)
VALUE ('Auto ajuda', 'Oferece conselhos e estratégias para a vida.');

INSERT INTO categorias (nome, descricao)
VALUE ('Acadêmico', 'Aborda temas de conhecimento específico.');



-- Exercício Extra - livros

INSERT INTO livros (titulo,isbn,ano,categoria_id)
VALUE ('A Rainha Vermelha', '9783551583260', 2015, 3);

INSERT INTO livros (titulo,isbn,ano,categoria_id)
VALUE ('Jogos Vorazes', '9780439023481', 2008, 3);

INSERT INTO livros (titulo,isbn,ano,categoria_id)
VALUE ('A Biblioteca da Meia-Noite', '9788413621654', 2020, 4);

INSERT INTO livros (titulo,isbn,ano,categoria_id)
VALUE ('Manual de assassinato para boas garotas: 1', '9786555604900', 2019, 4);

INSERT INTO livros (titulo,isbn,ano,categoria_id)
VALUE ('O silêncio de Maria', '9788428506953',1998, 5);

INSERT INTO livros (titulo,isbn,ano,categoria_id)
VALUE ('Catecismo da Igreja Católica', '9780225666915',1992, 5);

INSERT INTO livros (titulo,isbn,ano,categoria_id)
VALUE ('A Psicologia Finaceira', '9786555111101',2021, 6);

INSERT INTO livros (titulo,isbn,ano,categoria_id)
VALUE ('A Riqueza das Nações', '9789681602109',1776, 6);

INSERT INTO livros (titulo,isbn,ano,categoria_id)
VALUE ('Você pode curar sua vida', '9780937611012',1984, 7);

INSERT INTO livros (titulo,isbn,ano,categoria_id)
VALUE ('A síndrome da boazinha: Como curar sua compulsão por agradar', '8576846551',2012, 7);


