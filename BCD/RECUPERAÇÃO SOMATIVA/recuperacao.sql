-- Active: 1794485985712@@127.0.0.1@3306@retrogame_recuperacao_davi

-- 4. Fase 1 - DDL: estrutura e restrições (25 pontos)

-- 1. Criar e selecionar o banco
-- Crie o banco retrogare_recuperacao e selecione-o.

CREATE DATABASE IF NOT EXISTS retrogame_recuperacao_davi;

USE retrogame_recuperacao_davi;

DROP DATABASE retrogame_recuperacao_davi;


-- 2. Tabela CLIENTE
-- Crie os campos especificados e garanta obrigatoriedade, e-mail exclusivo e ativo por padrão.

create table cliente(
    id_cliente INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    telefone VARCHAR(20),
    ativo BOOLEAN DEFAULT true
);


-- 3. PLATAFORMA e CATEGORIA
-- Crie as duas tabelas auxiliares com suas chaves e valores exclusivos. Essas tabelas serão referenciadas por JOGO.

create Table plataforma(
    id_plataforma INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(80)
);
create table categoria(
    id_categoria INT PRIMARY KEY AUTO_INCREMENT,
    descricao VARCHAR(80) NOT NULL UNIQUE
);



-- 4. Tabela JOGO
-- Crie a tabela com PK, código exclusivo, estoque não negativo e FKs para PLATAFORMA e CATEGORIA.

create table jogo(
    id_jogo INT PRIMARY KEY AUTO_INCREMENT,
    titulo VARCHAR(150) NOT NULL, 
    codigo VARCHAR(15) NOT NULL UNIQUE, 
    ano_lancamento INT NOT NULL,
    quantidade_disponivel INT DEFAULT 0 CHECK(quantidade_disponivel >= 0), 
    id_plataforma INT NOT NULL,
    id_categoria INT NOT NULL,
    CONSTRAINT fk_jogo_plataforma FOREIGN KEY (id_plataforma) REFERENCES plataforma(id_plataforma),
    CONSTRAINT fk_jogo_categoria FOREIGN KEY (id_categoria) REFERENCES categoria(id_categoria)
);


-- 5. Tabela LOCACAO
-- Crie PK, FKs obrigatorias, DEFAULTs e CHECK do status. Preserve os historicos contra exclusoes.

create table locacao (
    id_locacao INT PRIMARY KEY AUTO_INCREMENT,
    data_retirada DATETIME DEFAULT CURRENT_TIMESTAMP,
    data_prevista DATE NOT NULL,
    data_devolucao DATE NULL, 
    id_cliente INT NOT NULL,
    id_jogo INT NOT NULL,
    id_plataforma INT NOT NULL,
    status_locacao VARCHAR(20) DEFAULT 'ABERTA' check (status_locacao in ("ABERTA", "DEVOLVIDA", "ATRASADA")),
    CONSTRAINT fk_locacao_jogo FOREIGN KEY (id_jogo) REFERENCES jogo(id_jogo),
    CONSTRAINT fk_locacao_plataforma FOREIGN KEY (id_plataforma) REFERENCES plataforma(id_plataforma),
    CONSTRAINT fk_locacao_cliente FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente)
);

-- 6. ALTER TABLE
-- Acrescente desenvolvedora VARCHAR(100) à tabela JOGO usando ALTER TABLE.
alter table jogo add desenvolvedora varchar(100);
-- 5. Fase 2- DML: manipulação de dados (25 pontos)

-- 7. Inserir clientes
-- Insira pelo menos 4 clientes. Um deles deve ter telefone NULL.

INSERT INTO cliente (nome, email, telefone, ativo) VALUES
('Davi Silva', 'davi.silva@email.com', '11999999999', TRUE),
('Ana Souza', 'ana.souza@email.com', '1999999999999', TRUE),
('Franz kramer', 'franz.kramer@email.com', '11999999', TRUE),
('gabi araujo', 'gabi.araujo@email.com', NULL, TRUE),
('felipe oliveira', 'felipe.oliveira@email.com', '11987654321', TRUE);

SELECT * FROM cliente

-- 8. Inserir plataformas, categorias e jogos
-- Insira ao menos 2 plataformas, 2 categorias e 6 jogos, com códigos, anos e estoques diferentes, respeitando as FKs.
INSERT INTO plataforma (nome) VALUES
('PlayStation 5'),
('Xbox Series X');

INSERT INTO categoria (descricao) VALUES
('Ação'),
('Aventura');

INSERT INTO jogo (titulo, codigo, ano_lancamento, quantidade_disponivel, id_plataforma, id_categoria, desenvolvedora) VALUES
('God of War Ragnarok', 'GOWR2022', 2022, 10, 1, 1, 'Santa Monica Studio'),
('Horizon Forbidden West', 'HFW2022', 2022, 5, 1, 2, 'Guerrilla Games'),
('Halo Infinite', 'HI2021', 2021, 8, 2, 1, '343 Industries'),
('Forza Horizon 5', 'FH52021', 2021, 12, 2, 2, 'Playground Games'),
('Spider-Man: Miles Morales', 'SMMM2020', 2020, 7, 1, 1, 'Insomniac Games'),
('FIFA 23', 'FIFA232022', 2022, 15, 2, 2, 'EA Sports');


-- 9. Inserir locacoes
-- Insira ao menos 3 locações ABERTAS de clientes e jogos existentes; planeje a redução de estoque correspondente.

INSERT INTO locacao (id_locacao, data_retirada, data_prevista, data_devolucao, id_cliente, id_jogo, id_plataforma, status_locacao ) VALUES
(DEFAULT, '2024-06-01 10:00:00', '2024-06-10', NULL, 1, 1, 1, 'ABERTA'),
(DEFAULT, '2024-06-02 11:00:00', '2024-06-12', NULL, 2, 2, 1, 'ABERTA'),
(DEFAULT, '2024-06-03 12:00:00', '2024-06-13', NULL, 3, 3, 2, 'ABERTA');


-- 10. SELECT + UPDATE
-- Localize um cliente com SELECT e modifique seu telefone com UPDATE e WHERE.
SELECT id_cliente, nome, telefone
 FROM cliente

UPDATE cliente
set telefone = '19944444'
WHERE id_cliente = 2;


-- 11. UPDATE em lote
-- Acrescente 2 unidades ao estoque de cada jogo lançado a partir do ano 2000. Use condição adequada.
update jogo
set quantidade_disponivel = quantidade_disponivel + 2
where ano_lancamento >= 2000;



-- 12. DELETE e proteção do histórico
-- Crie e exdua um cliente sem locações. Tente excluir um diente com locação e registre o resultado e a justificativa técnica.
delete from cliente where id_cliente = 3;
delete from cliente where id_cliente = 5;
SELECT * FROM cliente
--  erro aconteceu porque o usuário 1 possui um empréstimo registrado na tabela emprestimo, pois é uma chave estrangeira ( FOREIGN KEY)

-- 6. Fase 3 - DQL: consultas e análise (30 pontos)

-- 13. SELECT basico
-- Liste titulo, ano de lancamento e quantidade disponivel de todos os jogos.
select titulo, ano_lancamento, quantidade_disponivel
from jogo


-- 14. WHERE + ORDER BY
-- Mostre jogos com estoque maior que 2, do maior para o menor estoque.

SELECT titulo, ano_lancamento, quantidade_disponivel
from jogo


-- 15. LIKE
-- Pesquise jogos cujo titulo contenha uma palavra escolhida por você.

select titulo, ano_lancamento, quantidade_disponivel
from jogo
WHERE titulo like '%Horizon%'


-- 16. BETWEEN
-- Liste os jogos com ano de lançamento entre 1990 e 2005.

select titulo, ano_lancamento, quantidade_disponivel
from jogo
where ano_lancamento between 1990 and 2005  

-- 17. Funcoes agregadas
-- Apresente COUNT, SUM, AVG, MIN e MAX sobre os estoques dos jogos, com aliases claros.
select count(quantidade_disponivel) as quantidade_jogos,
SUM(quantidade_disponivel) as soma_estoque,
AVG(quantidade_disponivel) as media_estoque,
MIN(quantidade_disponivel) as min_estoque,
MAX(quantidade_disponivel) as max_estoque
from jogo;


-- 18. INNER JOIN
-- Liste ID da locação, nome do cliente, titulo do jogo, data de retirada e status.

select l.id_locacao, c.nome, j.titulo, l.data_retirada, l.status_locacao
from locacao l
inner JOIN cliente c on l.id_cliente = c.id_cliente
inner join jogo j on l.id_jogo = j.id_jogo


-- 19. JOIN + WHERE
-- Exiba apenas locações com status ABERTA.

select l.id_locacao, c.nome, j.titulo, l.data_retirada, l.status_locacao
FROM locacao l
inner join cliente c on l.id_cliente = c.id_cliente
inner join jogo j on l.id_jogo = j.id_jogo
where l.status_locacao = 'ABERTA'


-- 20. GROUP BY
-- Mostre cada cliente que possui locações e a respectiva quantidade, em ordem decrescente.


select c.nome, count(l.id_locacao) as quantidade_locacoes
from locacao l
inner join cliente c on l.id_cliente = c.id_cliente
group by c.nome
order by quantidade_locacoes desc;

-- 21. LEFT JOIN
-- Mostre todos os clientes, inclusive os que nunca locaram, e a quantidade de locações de cada um.

select c.nome, count(l.id_locacao) as quantidade_locacoes
from cliente c
left join locacao l on c.id_cliente = l.id_cliente
group by c.nome;

-- 7. Fase 4- TCL: transações e integridade (20 pontos)

-- 22. Transação de locação
-- Em uma transação, cadastre nova locação, reduza o estoque em 1 com condição de estoque positivo, faça SELECT para conferir e finalize com COMMIT.
-- Identifique como evitar registrar locação sem unidade disponível.

-- para evitar registrar locação sem unidade disponível, podemos utilizar uma condição no UPDATE que só permita a redução do estoque se a quantidade_disponivel for maior que 0. Caso contrário, a transação não será concluída e o estoque não será alterado.
-- select quantidade_disponivel from jogo where id_jogo = 1;
START TRANSACTION;
INSERT INTO locacao (data_retirada, data_prevista, status_locacao, id_cliente, id_jogo, id_plataforma) VALUES 
(NOW(), '2024-06-20', 'ABERTA', 1, 1, 1);
UPDATE jogo SET quantidade_disponivel = quantidade_disponivel - 1 
WHERE id_jogo = 1 AND quantidade_disponivel > 0;
SELECT * FROM locacao;
COMMIT;


-- 23. ROLLBACK
-- Inicie transação; altere propositalmente o estoque de um jogo; consulte antes e depois; faça ROLLBACK e comprove o retorno ao valor original.

START TRANSACTION;
update jogo set quantidade_disponivel = quantidade_disponivel - 1 where id_jogo = 1;
select quantidade_disponivel from jogo where id_jogo = 1;
ROLLBACK;

-- 24. SAVEPOINT
-- Altere estoques de dois jogos dentro de uma transação. Após a primeira alteração, crie SAVEPOINT. Desfaça somente a segunda com ROLLBACK TO
-- SAVEPOINT e confirme a primeira.



-- 25. Transação de devolução
-- Encontre locação ABERTA, atualize status para DEVOLVIDA e a data, devolva uma unidade ao estoque e finalize com COMMIT.



