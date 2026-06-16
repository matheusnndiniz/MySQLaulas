create database empresa;
use empresa;

create table funcionario (
   codfun integer not null auto_increment primary key,
   nome varchar(40) not null,
   depto char(2),
   funcao char(20),
   salario decimal(10, 2),
   admissao date
);

select * from funcionario;
select nome, funcao from funcionario;
select nome, depto from funcionario where depto='3';
select nome, salario from funcionario order by nome;
select nome, salario from funcionario order by nome desc;
select * from funcionario where codfun = 7;
update funcionario set salario = "3200.56" where codfun = 7

insert into funcionario (nome, depto, funcao, salario, admissao) values ('Rogerio Castro', 3, 'Design', 1150.00, '2004-10-21');
insert into funcionario (nome, depto, funcao, salario, admissao) values ('Melissa Silveira', 3, 'DBA', 1380.00, '2006-04-26');
insert into funcionario (nome, depto, funcao, salario, admissao) values ('Augusto Souza', 3, 'Programador', 1207.50, '1980-05-10');
insert into funcionario (nome, depto, funcao, salario, admissao) values ('Marcelo Souza', 3, 'Analista', 2587.63, '1999-12-15');
insert into funcionario (nome, depto, funcao, salario, admissao) values ('Aparecida Silva', 3, 'Secretária', 2415.00, '2000-12-21');
insert into funcionario (nome, depto, funcao, salario, admissao) values ('Willian Dutra', 5, 'Vendedor', 1759.50, '2011-02-15');
insert into funcionario (nome, depto, funcao, salario, admissao) values ('Solange Pacheco', 5, 'Supervisora', 1839.44, '2012-04-04');
insert into funcionario (nome, depto, funcao, salario, admissao) values ('Carla Ribeiro', 2, 'Secretária', 1380.00, '2013-03-17');
insert into funcionario (nome, depto, funcao, salario, admissao) values ('Alberto Gomes', 3, 'Vendedor', 1759.50, '2015-01-22');
insert into funcionario (nome, depto, funcao, salario, admissao) values ('Audrey Toledo', 2, 'Supervisor', 2184.33, '2014-03-16');
insert into funcionario (nome, depto, funcao, salario, admissao) values ('Sandra Manzato', 2, 'Analista', 2000.00, '2013-09-22');
insert into funcionario (nome, depto, funcao, salario, admissao) values ('Marcio Canuto', 2, 'Programador', 3450.00, '2014-11-04');

update funcionario set funcao = "Supervisor" where codfun = 12;