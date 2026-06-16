create database empresacontrec;
use empresacontrec;

create table contrec (
    nome varchar(40),
	duplicata integer primary key not null,
    descricao varchar(40),
    valor decimal (10, 2),
    vencimento DATE,
    banco varchar(10)
);

INSERT INTO contrec(nome, duplicata, descricao, valor, vencimento, banco) VALUES ('FORRO E PISO AMARAL LTDA.', 100100, 'AZULEJO BRIL', 5000, '20/01/2021', 'ITAU');
INSERT INTO contrec(nome, duplicata, descricao, valor, vencimento, banco) VALUES ('MADEREIRA FERNANDES S/C. LTDA.', 100110, 'CAIBRO', 2500, '22/01/2021', 'ITAU');
INSERT INTO contrec(nome, duplicata, descricao, valor, vencimento, banco) VALUES ('MADEREIRA FERNANDES S/C. LTDA.', 100120, 'RUFO', 1500, '15/10/2021', 'BRADESCO');
INSERT INTO contrec(nome, duplicata, descricao, valor, vencimento, banco) VALUES ('FORRO E PISO AMARAL LTDA.', 100130, 'AZULEJO GOLD', 8000, '15/10/2021', 'UNIBANCO');
INSERT INTO contrec(nome, duplicata, descricao, valor, vencimento, banco) VALUES ('CONCREGEL - CONCRETO USINADO LTDA.', 200120, 'CONCRETO', 10000, '26/04/2012', 'BCN');
INSERT INTO contrec(nome, duplicata, descricao, valor, vencimento, banco) VALUES ('GARGAMEL - DISTRIBUIDORA DE AÇO', 200125, 'AÇO TEMPERADO', 2000, '26/04/2012', 'BCN');
INSERT INTO contrec(nome, duplicata, descricao, valor, vencimento, banco) VALUES ('CONCREGEL - CONCRETO USINADO LTDA.', 200130, 'CONCRETO', 11000, '26/09/2012', 'ITAU');
INSERT INTO contrec(nome, duplicata, descricao, valor, vencimento, banco) VALUES ('GESSO FORTE S/C. LTDA.', 250350, 'FORRO DE GESSO', 1500, '26/01/2012', 'BRADESCO');
INSERT INTO contrec(nome, duplicata, descricao, valor, vencimento, banco) VALUES ('METAHYDRA - METAIS HIDRÁULICOS LTDA.', 250360, 'MISTURADOR', 500, '18/12/2015', 'UNIBANCO');
INSERT INTO contrec(nome, duplicata, descricao, valor, vencimento, banco) VALUES ('METAHYDRA - METAIS HIDRÁULICOS LTDA.', 250370, 'VALVULAS HIDRAULICAS', 3400, '26/04/2012', 'UNIBANCO');
INSERT INTO contrec(nome, duplicata, descricao, valor, vencimento, banco) VALUES ('GESSO FORTE S/C. LTDA.', 250380, 'FORRO DE GESSO', 3500, '26/04/2012', 'UNIBANCO');
INSERT INTO contrec(nome, duplicata, descricao, valor, vencimento, banco) VALUES ('GARGAMEL - DISTRIBUIDORA DE AÇO LTDA.', 453360, 'AÇO TEMPERADO', 1500, '15/06/2012', 'ITAU');
INSERT INTO contrec(nome, duplicata, descricao, valor, vencimento, banco) VALUES ('METAHYDRA - METAIS HIDRÁULICOS LTDA.', 453365, 'MISTURADOR', 5400, '15/06/2012', 'BRADESCO');
INSERT INTO contrec(nome, duplicata, descricao, valor, vencimento, banco) VALUES ('GESSO FORTE S/C. LTDA.', 453370, 'CANTONEIRA', 2350, '27/12/2019', 'ITAU');
INSERT INTO contrec(nome, duplicata, descricao, valor, vencimento, banco) VALUES ('GARGAMEL - DISTRIBUIDORA DE AÇO LTDA.', 453380, 'ARAME', 1550, '27/12/2019', 'BCN');
INSERT INTO contrec(nome, duplicata, descricao, valor, vencimento, banco) VALUES ('FORRO E PISO AMARAL LTDA.', 980130, 'AZULEJO SILVER', 4000, '11/12/2020', 'ITAU');
INSERT INTO contrec(nome, duplicata, descricao, valor, vencimento, banco) VALUES ('MADEREIRA FERNANDES S/C. LTDA.', 770710, 'CAIBRO', 2500, '15/11/2020', 'UNIBANCO');
INSERT INTO contrec(nome, duplicata, descricao, valor, vencimento, banco) VALUES ('FORRO E PISO BRASIL LTDA.', 985001, 'CAIBRO', 3000, '11/09/2020', 'ITAU');
INSERT INTO contrec(nome, duplicata, descricao, valor, vencimento, banco) VALUES ('MADEREIRA MENDONCA S/C. LTDA.', 985002, 'CAIBRO', 2500, '12/03/2020', 'UNIBANCO');
INSERT INTO contrec(nome, duplicata, descricao, valor, vencimento, banco) VALUES ('CONCREGEL - CONCRETO USINADO LTDA.', 888132, 'RUFO', 2500, '05/03/2012', 'ITAU');


SELECT nome, vencimento, valor FROM contrec;
SELECT duplicata FROM contrec WHERE banco = 'BRADESCO';
SELECT duplicata FROM contrec WHERE banco = 'ITAU';
SELECT duplicata, vencimento, valor, nome FROM contrec WHERE BANCO NOT IN ('BRADESCO', 'UNIBANCO');
SELECT duplicata, valor FROM contrec WHERE nome = 'GESSO FORTE S/C. LTDA.';
SELECT * FROM contrec ORDER BY nome ASC;
SELECT nome, banco, valor, vencimento FROM contrec ORDER BY vencimento ASC;
UPDATE contrec SET banco = 'UNIBANCO' WHERE banco = 'BCN';
SELECT DISTINCT nome FROM contrec WHERE banco = 'BRADESCO';
SELECT nome FROM contrec WHERE descricao = 'CAIBRO';
SELECT descricao FROM contrec WHERE nome = 'FORRO E PISO AMARAL LTDA.';
SELECT nome FROM contrec WHERE descricao IN ('CONCRETO', 'RUFO');
SELECT avg(valor) FROM contrec WHERE descricao = 'CAIBRO';
SELECT DISTINCT nome FROM contrec WHERE valor = (SELECT MIN(valor) FROM contrec);
SELECT DISTINCT nome FROM contrec WHERE descricao LIKE 'AZULEJO%';
SELECT SUM(valor) FROM contrec WHERE descricao = 'AÇO TEMPERADO';
SELECT DISTINCT nome FROM contrec WHERE banco in ('BRADESCO', 'ITAU');