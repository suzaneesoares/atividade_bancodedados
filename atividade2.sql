create database locacao;
use locacao;

create table cliente(
cliente_id int primary key auto_increment,
nome varchar (45),
endereco varchar(45),
bairro varchar (45),
cidade varchar (45),
UF varchar(2),
telefone varchar (45)
);

create table titulo(
titulo_id int primary key auto_increment,
nome varchar(45),
tipo varchar (45),
locado int
);

create table locacoes(
locacoes_id int primary key auto_increment,
cliente_id int,
titulo_id int,
data_saida date,
data_retorno date,
foreign key (cliente_id) references cliente (cliente_id),
foreign key (titulo_id) references titulo (titulo_id)
);

insert into cliente (nome, endereco, bairro, cidade, UF, telefone) 
values ('Suzane', 'x', 'x', 'Itapetininga', 'SP', 159985236975);

insert into cliente (nome, endereco, bairro, cidade, UF, telefone) 
values ('Maria', 'y', 'y', 'Rio de Janeiro', 'RJ', 159985259680);

insert into cliente (nome, endereco, bairro, cidade, UF, telefone) 
values ('Felipe', 'z', 'z', 'São Paulo', 'SP', 1599852368595);

insert into cliente (nome, endereco, bairro, cidade, UF, telefone) 
values ('Luisa', 'a', 'a', 'Sorocaba', 'SP', 159985283975);

insert into cliente (nome, endereco, bairro, cidade, UF, telefone) 
values ('Ana', 'b', 'b', 'Nitéroi', 'RJ', 1599852900975);

select * from cliente;

insert into titulo (nome, tipo, locado) 
values ('Encatado', 'Infatil', '5');

insert into titulo (nome, tipo, locado) 
values ('Rapunzel', 'Infatil', '5');

insert into titulo (nome, tipo, locado) 
values ('Diario de uma paixão', 'Romance', '5');

insert into titulo (nome, tipo, locado) 
values ('A cinco passos de você', 'Drama/Romance', '5');

insert into titulo (nome, tipo, locado) 
values ('As vantagens de ser invisívil', 'Drama/Romance', '5');

select * from titulo;

insert into locacoes (cliente_id, titulo_id, data_saida, data_retorno)
values (1, 1, '2025-10-03', '2025-10-04');

insert into locacoes (cliente_id, titulo_id, data_saida, data_retorno)
values (2, 2, '2025-10-04', '2025-10-05');

insert into locacoes (cliente_id, titulo_id, data_saida, data_retorno)
values (3, 3, '2025-10-05', '2025-10-06');

insert into locacoes (cliente_id, titulo_id, data_saida, data_retorno)
values (4, 4, '2025-10-06', '2025-10-07');

insert into locacoes (cliente_id, titulo_id, data_saida, data_retorno)
values (5, 5, '2025-10-07', '2025-10-08');

select * from locacoes;

delete from locacoes
where cliente_id = 5;

delete from cliente
where cliente_id = 5;

delete from locacoes
where cliente_id = 4;

delete from cliente
where cliente_id = 4;

delete from locacoes
where cliente_id = 3;

delete from cliente
where cliente_id = 3;

select * from cliente;

select * from locacoes;

delete from titulo
where titulo_id = 5;

delete from titulo
where titulo_id = 4;

delete from titulo
where titulo_id = 3;

select * from titulo;

update cliente
set endereco = 'f'
where cliente_id = 1;

update cliente
set endereco = 'x'
where cliente_id = 2;

select * from cliente;

update titulo
set tipo = 'Comédia'
where titulo_id = 1;

update titulo
set tipo = 'Romance'
where titulo_id = 2;

select * from titulo;

update locacoes
set data_retorno = '2025-10-09'
where titulo_id = 1;

update locacoes
set data_retorno = '2025-10-12'
where titulo_id = 2;

select * from locacoes;






