-- Active: 1793274565022@@127.0.0.1@3306@smartcoffe_index_davi
-- AULA - INDEX E NORMALIZAÇÃO
-- AULA 11 - INDEX E NORMALIZAÇÃO
-- ENCONTRAR PROBLEMAS E NORMALIZAR

DROP TABLE IF EXISTS `smartcoffe_index_davi`;

create database if not exists `smartcoffe_index_davi`;

use `smartcoffe_index_davi`;

-- tabela errada 1:
create table pedido_completo(
    id_pedido int primary key,
    data_pedido datetime,
    cliente_nome VARCHAR(100),
    cleiente_email VARCHAR(120),
    cliente_cidade VARCHAR(80),
    produto1 VARCHAR(100),
    produto2 VARCHAR(100),
    produto3 VARCHAR(100),
    categoria1 VARCHAR(80),
    categoria2 VARCHAR(80),
    categoria3 VARCHAR(80),
    quantidade1 int,
    quantidade2 int,
    quantidade3 int
);

insert into pedido_completo values(1, '2024-06-01 10:00:00', 'João Silva', 'joao.silva@email.com', 'São Paulo', 'Café Expresso', 'Café com Leite', null, 'Bebidas Quentes', 'Bebidas Quentes', 'Bebidas Quentes', 2, 1, 1);

-- correções:
-- cliente - produto - categoria - pedido
CREATE TABLE cliente (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    cidade VARCHAR(80)
);


INSERT INTO cliente values(DEFAULT, 'davi', 'davi.silva@email.com', 'limeira');

select * from cliente;

create table categoria(
    id_categoria int auto_increment,
    nome VARCHAR(80) not null UNIQUE,
    constraint pk_categoria primary key(id_categoria)
);
insert into categoria values(DEFAULT, 'bebidas quentes');
insert into categoria values(DEFAULT, 'bebidas frias');



create table produto(
    id_produto int auto_increment,
    nome VARCHAR(100) not null ,
    id_categoria int not null,
    preco DECIMAL(10,2) NOT NULL DEFAULT 0,
    constraint pk_produto primary key(id_produto),
    constraint fk_categoria_produto foreign key(id_categoria) references categoria(id_categoria)
);

insert into produto values(DEFAULT, 'Café Expresso', 1, 5.00);
insert into produto values(DEFAULT, 'Café com Leite', 1, 6.00);
select * from produto;


create table pedido (
    id_pedido int AUTO_INCREMENT,
    data_pedido DATETIME NOT NULL,
    constraint pk_pedido PRIMARY KEY(id_pedido),
    id_cliente int not null,
    constraint fk_cliente_pedido FOREIGN KEY (id_cliente) REFERENCES cliente (id_cliente)
);

insert into pedido values(DEFAULT, '2024-06-01 10:00:00', 1);

select * from pedido;

create Table item_pedido (
    id_item int AUTO_INCREMENT,
    id_pedido int not null,
    id_produto int not null,
    quantidade int not null check (quantidade >0),
    preco_unitario decimal(10,2) not NULL,
    constraint pk_item_pedido_cliente PRIMARY KEY (id_item),
    constraint fk_pedido_item FOREIGN KEY (id_pedido) REFERENCES pedido (id_pedido),
    constraint fk_produto_item FOREIGN KEY (id_produto ) REFERENCES produto (id_produto)
);
insert into item_pedido values(DEFAULT, 1, 1, 2, 5.00);
insert into item_pedido values(DEFAULT, 1, 2, 1, 6);

select * from item_pedido;


-- FORMAS DE CORREÇÃO - 1FN
-- PRIMEIRA CORREÇÃO DA TABELA SERIA ELIMINAR GRUPOS REPETITIVOS COMO PRODUTO1, PRODUTO2, PRODUTO3
-- A FORMA 1FN FAZ SENTIDO AQUI POR QUE UM PEDIDO PODE POSSUIR QUALQUER QUANTIDADE DE ITENS SEM CRIAR NOVAS COLUNAS

-- FORMAS DE CORREÇÃO - 2FN
-- SEPARAR CLIENTE, PRODUTO E CATEGORIA
-- OS DADOS DE CLIENTE NÃO PERTENCEM AO PEDIDO. ELES DESCREVEM O CLIENTE. O NOME CATEGORIA TAMBÉM NÃO DEVE SER REPETIDO

-- CHAVE É COMPOSTA POR (id_pedido, id_cliente)
-- PEDIDO DEPENDE DE CLIENTE
-- A 2FN APARECE DE FORMA CONCRETA: EM UMA CHAVE COMPOSTA, ATRIBUTOS COMUNS DEPENDER DA CHAVE INTEIRA

-- FORMAS DE CORREÇÃO - 3FN
-- VERSÃO INCORRETA DE PRODUTO
-- NOME_CATEGORIA DEPENDE DE ID_CATEGORIA PORTANTO, ELE DEVE ESTAR EM CATEGORIA

-- RESUMO
-- 1FN RESOLVE GRUPOS REPETITIVOS
-- 2FN RESOLVE DEPENDENCIAS PARCIAIS
-- 3FN REMOVE DEPENDENCIAS INDEVIDAS ENTRE ATRIBUTOS NÃO-CHAVE

-- REDUNDÂNCIA QUE DEVE PERMANECER
-- ITEM_PEDIDO.PRECO_UNITARIO DEVE GUARDAR O PREÇO PRATICO NO MOMENTO DA VENDA.

-- MESMO QUE PRODUTO, PREÇO MUDE AMANHÃ, O HISTÓRICO DO PEDIDO PRECISA CONTINUAR CORRETO.

-- INDEXACAO
-- ANALIZAMOS O MODELO E CORRIGIMOS, AGORA IREMOS ANALSAR OS DADOS 
-- EX  1: CONSULTA POR NOME DO CATEGORIA
SELECT NOME FROM categoria
WRHERE NOME = 'CAFÉS';
-- CRIAR INDEXAÇÃO PARA A COLUNA NOME 
CREATE INDEX idx_categoria_nome ON categoria(nome);

-- EX 2: PEDIDOS DE UM CLIENTE POR DATA
SELECT DATA_PEDIDO FROM PEDIDO
WHERE ID_CLIENTE = 1 AND DATA_PEDIDO >= '2024-06-01' 
ODER BY DATA_PEDIDO;

-- CICRIAR INDEXAÇÃO PARA A COLUNA ID_CLIENTE E DATA_PEDIDO
CREATE INDEX idx_pedido_cliente_data ON pedido(id_cliente, data_pedido); 

-- INDEX NÃO CORRIGE TABELA ERRADA
-- MODELO ERRADO + INDEX = MODELO ERRADO MAIS RÁPIDO
-- MODELO CORRETO + INDEX JUSTIFICADO = ESTRUTURA CONSISTENTE E ACESSO EFICIENTE

-- SHOW INDEX E EXPLAIN

SHOW INDEX FROM CLIENTE;

SHOW INDEX FROM PEDIDO;

EXPLAIN SELECT * FROM PEDIDO
WHERE ID_CLIENTE = 1 AND DATA_PEDIDO >= '2026-10-01';


-- ULTIMAS OBS
-- INDEX MELHORA CAMINHOS DE ACESSO, MAS NÃO ELIMINA REDUNDANCIA, DEPENDENCIA PARCIAL OU ANOMALIA ESTRUTURAL

-- MUITOS INDICES OCUPAM ESPAÇO E PRECISAM SER ATUALIZADOS EM INSERT, UPDATE E DELETE. DEVEM EXISTIR POR NECESSIDADE REAL DE CONSULTA

-- EXERCICIO - REVISAO
-- TABELA ERRADA 2

CREATE TABLE fornecedor_produto_errado (
    id_fornecedor INT,
    id_produto INT,
    nome_fornecedor VARCHAR(100),
    telefone_fornecedor VARCHAR(20),
    nome_produto VARCHAR(100),
    preco_atual_produto DECIMAL(10,2),
    preco_compra DECIMAL(10,2),
    prazo_entrega_dias INT,
    PRIMARY KEY (id_fornecedor, id_produto)
    
);

-- QUESTÕES TEORICAS
-- EX 1: IDENTIFIQUE AS DEPENDENCIAS

-- 2FN

-- EX 2: REESTRUTURE 

CREATE TABLE if NOT exists fornecedor (
    id_fornecedor INT AUTO_INCREMENT ,
    nome_fornecedor VARCHAR(100) NOT NULL,
    telefone_fornecedor VARCHAR(20),
    constraint pk_fornecedor PRIMARY KEY (id_fornecedor)
);

create table item_fornecedor (
    id_item_fornecedor INT AUTO_INCREMENT,
    id_fornecedor INT NOT NULL,
    id_produto INT NOT NULL,
    preco_atual_produto DECIMAL(10,2),
    preco_compra DECIMAL(10,2),
    prazo_entrega_dias INT,
    constraint pk_item_fornecedor PRIMARY KEY (id_item_fornecedor),
    constraint fk_item_fornecedor_fornecedor FOREIGN KEY (id_fornecedor) REFERENCES fornecedor (id_fornecedor),
    constraint fk_item_fornecedor_produto FOREIGN KEY (id_produto) REFERENCES produto (id_produto)
);

-- EX 3: CRIE INDICES PARA PRODUTOS E FORNECEDORES EM PEDIDOS 
create index idx_fornecedor_id_nome ON fornecedor(nome_fornecedor, id_fornecedor);
create index idx_produto_nome on produto(NOME);

create index idx_pedido_data_pedido on pedido(data_pedido)


-- EX 4 LISTE INDICES EXISTENTES EM PRODUTOS E FORNECEDORES
show INDEX from fornecedor;
show index from pedido;


-- EX 5: EXECUTE O EXPLAIN ANTES E DEPOIS
explain 
SELECT * FROM pedido 
WHERE id_pedido = 1 ;

-- EX 6: EXPLIQUE O PORQUE NÃO DEVEMOS INDEXAR TODAS AS COLUNAS


-- Pois as tabelas que são constantemente alteradas que devem ser indexadas, para que não sofra sobrecarga de informações e não deixe nosso BD pesado
