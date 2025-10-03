create database gerencia_vendas;
use gerencia_vendas;

create table produtos2(
produto_id INT primary key auto_increment,
nome VARCHAR (50),
preco decimal (10,2),
estoque integer
);

create table vendas(
venda_id INT primary key auto_increment,
produto_id integer,
quantidade integer,
data_venda date,
foreign key (produto_id) references produtos2 (produto_id)
);

# comandos do tipo DML
insert into produtos2(nome, preco, estoque)
values ('notebook Dell', 5000.00, 10);

select * from produtos2;

insert into produtos2 (nome, preco, estoque)
values ('Monitor UltraPower27" ', 3000.00, 15);

insert into produtos2 (nome, preco, estoque)
values ('Mouse ', 80.00, 65);

insert into produtos2 (nome, preco, estoque)
values ('Teclado ', 1500.00, 20);

insert into produtos2 (nome, preco, estoque)
values ('Microfone ', 2000.00, 8);

select * from produtos2;
#describe vendas;

insert into vendas ( produto_id, quantidade, data_venda)
values(2,3, '2025-10-03');

insert into vendas ( produto_id, quantidade, data_venda)
values(3,5, '2025-10-03');

insert into vendas ( produto_id, quantidade, data_venda)
values(4,10, '2025-10-03');

insert into vendas ( produto_id, quantidade, data_venda)
values(5,2, '2025-10-03');

#update
update produtos2 
set preco = 4900.00 
where produto_id = 2;

update vendas
set quantidade = 4
where venda_id = 3;

delete from produtos2
where produto_id = 1;

delete from vendas
where venda_id = 3;

select *from produtos2;

select nome, preco from produtos2;

select venda_id, quantidade from vendas;

select *from vendas
where venda_id = 1;

#Atividade01
create database locacao;
use locacao;

create table cliente (
id_cliente int primary key auto_increment,
nome varchar(45),
endereco varchar(45),
bairro varchar(45),
cidade varchar(45),
UF varchar(2),
telefone varchar(45)
);

create table titulo(
id_titulo int primary key auto_increment,
nome varchar(45),
tipo varchar(45),
locado int
);

create table locacoes1(
id_locacoes int primary key auto_increment,
id_cliente int,
id_titulo int,
data_saida date,
data_retorno date,
foreign key (id_cliente) references cliente (id_cliente),
foreign key (id_titulo) references titulo (id_titulo)
);

# comandos do tipo DML

#insert cliente
insert into cliente (nome, endereco, bairro, cidade, UF, telefone)
values('Maria', 'Rua Padre Antonio', 'Vila Nova', 'Itapetininga', 'SP', 9999-9999);

insert into cliente (nome, endereco, bairro, cidade, UF, telefone)
values('Eduarda', 'Rua Vieira Marcos', 'Vila Venancio', 'Itapevi', 'SP', 8888-8888);

insert into cliente (nome, endereco, bairro, cidade, UF, telefone)
values('Kaua', 'Rua Santa Maria', 'Vila Rosa', 'Itaporanga', 'SP', 7777-7777);

insert into cliente (nome, endereco, bairro, cidade, UF, telefone)
values('Augusto', 'Rua Miranda', 'Vila Ipanema', 'Belo Novo', 'RJ', 6666-6666);

insert into cliente (nome, endereco, bairro, cidade, UF, telefone)
values('Fatima', 'Rua Lima Pereira', 'Vila Marina', 'Jopevi', 'MG', 5555-5555);

#insert titulo
insert into titulo (nome, tipo, locado)
values('Enrolados', 'Infantil', 5);

insert into titulo (nome, tipo, locado)
values('Divertidamente', 'Infantil', 3);

insert into titulo (nome, tipo, locado)
values('Gente Grande', 'Comédia', 15);

insert into titulo (nome, tipo, locado)
values('Como Eu Era Antes de Você', 'Romance/Drama ', 8);

insert into titulo (nome, tipo, locado)
values('Quatro Vidas De Um Cachorro', 'TragiComédia', 11);

#insert locacoes
insert into locacoes1 (id_cliente, id_titulo, data_saida, data_retorno)
values(1, 1, '2025-09-29', '2025-10-03');

insert into locacoes1 (id_cliente, id_titulo, data_saida, data_retorno)
values(2,2,'2025-09-27', '2025-10-01');

insert into locacoes1 (id_cliente, id_titulo,data_saida, data_retorno)
values(3,3,'2025-09-19', '2025-09-30');

insert into locacoes1 (id_cliente, id_titulo,data_saida, data_retorno)
values(4,4,'2025-08-25', '2025-09-06');

insert into locacoes1 (id_cliente, id_titulo,data_saida, data_retorno)
values(5,5,'2025-08-31', '2025-09-16');

delete from locacoes1 
where id_locacoes = 5;

select *from  cliente;
select *from titulo;
select *from locacoes1;

#delete cliente
delete from titulo
where id_titulo = 3;

#update cliente
UPDATE cliente
SET nome = 'Maria Silva', telefone = '9999-0000'
WHERE id_cliente = 1;

update cliente
set nome = 'eduarda oliveira', telefone = '8888-0000'
where id_cliente = 2;

#update titulo
update titulo
set tipo = 'comédia/drama', locado = 18
where id_titulo = 3;

update titulo
set tipo = 'romance', locado = 12
where id_titulo = 4;

#update locacoes
update locacoes1
set data_retorno = '2025-10-05', id_cliente = 3, id_titulo = 2
where id_locacoes = 1;

update locacoes1
set data_retorno = '2025-10-03', id_cliente = 4, id_titulo = 5
where id_locacoes = 2;

