CREATE DATABASE Caixa;
USE Caixa;

CREATE TABLE clientes(
id INT PRIMARY KEY IDENTITY, 
nome VARCHAR (255)NOT NULL,
cpf varchar(255)unique,
data_nascimento DATE NOT NULL 
);

INSERT INTO clientes(nome, cpf, data_nascimento )
VALUES('ALAN', '000.524.662-15', '16-12-2007'),
('ISABEL', '592.992.778-10', '26-05-2002'),
('JHENY', '345.789.662-40', '07-09-2006'),
('AMANDA', '332.589.002-50', '05-12-2003'),
('GIOVANA', '775.110.543-70', '07-12-2006'),
('GUSTAVO', '335.693.775-90','31-12-2004'),
('HIAGO', '666.789.234-10', '11-08-2006'),
('PAULO', '000.555.23-89', '10-09-2006'),
('ARIANE', '009.999.777.99', '16-09-2007'),
('FERNANDA', '098.882.543-16','10-01-2005');

 select * from clientes
 
CREATE TABLE contas(
numero_conta VARCHAR (255)PRIMARY KEY ,
id_clientes INT UNIQUE,
tipo_conta VARCHAR (255)NOT NULL,
saldo int NOT NULL,
FOREIGN KEY (id_clientes) REFERENCES clientes (id)
);

INSERT INTO contas (numero_conta, id_clientes, tipo_conta, saldo)
VALUES('4789', 1, 'corrente', 1999),
('2222',2, 'poupança',20000),
('7895',3, 'salario',1987),
('0000',4, 'corrente', 6000),
('9099',5,'salario',8000),
('9090',6, 'poupança', 8090),
('1111', 7, 'salario', 5000),
('2345',8, 'corrente', 6500),
('6789', 9 , 'corrente', 7000),
('8888',10, 'poupança', 8900);

select * from contas

CREATE TABLE transacoes(
id INT PRIMARY KEY IDENTITY (1,1),
conta_origem VARCHAR (255) NOT NULL,
conta_destino VARCHAR (255),
valor DECIMAL (20,0) NOT NULL,
data_hora DATETIME NOT NULL
);
INSERT INTO transacoes (conta_origem, conta_destino, valor, data_hora)
VALUES('111222333444', '333444555666', 500.00, '2025-08-20T10:30:00'),
('222333444555', '444555666777', 750.50, '2025-08-21T12:45:00'),
('333444555666', '555666777888', 1200.00, '2025-08-21T18:20:00'),
('444555666777', '666777888999', 90.75,  '2025-08-22T09:10:00'),
('555666777888', '777888999000', 3100.25, '2025-08-22T20:55:00'),
('666777888999', '888999000111', 450.00, '2025-08-23T07:25:00'),
 SELECT * FROM transacoes