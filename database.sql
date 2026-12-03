-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Tempo de geração: 30/11/2026 às 02:13
-- Versão do servidor: 10.11.10-MariaDB-log
-- Versão do PHP: 8.5.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


CREATE TABLE `CATEGORIA` (
  `ID_Categoria` int(11) NOT NULL,
  `Nome` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `CATEGORIA` (`ID_Categoria`, `Nome`) VALUES
(3, 'Áudio'),
(4, 'Monitores'),
(2, 'Notebooks'),
(1, 'Smartphones'),
(5, 'Smartwatches'),
(6, 'Tablets');

CREATE TABLE `CLIENTE` (
  `CPF` varchar(11) NOT NULL,
  `Nome` varchar(150) NOT NULL,
  `Data_Nascimento` date NOT NULL,
  `Email` varchar(100) NOT NULL,
  `Telefone` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `CLIENTE` (`CPF`, `Nome`, `Data_Nascimento`, `Email`, `Telefone`) VALUES
('11122233344', 'Ana Laura Silva', '1990-05-14', 'ana@email.com', NULL),
('12312312399', 'Roberto Alves', '1993-09-30', 'roberto@email.com', NULL),
('22233344455', 'Fernanda Lima', '2001-07-19', 'fernanda@email.com', NULL),
('44455566677', 'Daniel Oliveira', '1979-12-01', 'daniel@email.com', NULL),
('45645645688', 'Lucas Pereira', '1995-02-25', 'lucas@email.com', NULL),
('55566677788', 'Carlos Costa', '1985-10-22', 'carlos@email.com', NULL),
('78978978977', 'Juliana Castro', '1982-08-04', 'juliana@email.com', NULL),
('98798798711', 'Camila Martins', '1988-11-12', 'camila@email.com', NULL),
('99988877766', 'Beatriz Souza', '1998-03-08', 'beatriz@email.com', NULL);

CREATE TABLE `ENDERECO` (
  `CPF_Cliente` varchar(11) NOT NULL,
  `Rotulo` varchar(50) NOT NULL,
  `CEP` varchar(10) NOT NULL,
  `Logradouro_Numero` varchar(150) NOT NULL,
  `Cidade_UF` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `ENDERECO` (`CPF_Cliente`, `Rotulo`, `CEP`, `Logradouro_Numero`, `Cidade_UF`) VALUES
('11122233344', 'Casa', '25800-000', 'Rua das Flores, 123', 'Três Rios/RJ'),
('11122233344', 'Trabalho', '25810-000', 'Av. Rio Novo, 500', 'Três Rios/RJ'),
('12312312399', 'Apto', '20040-002', 'Av. Rio Branco, 156', 'Rio de Janeiro/RJ'),
('22233344455', 'Casa', '90010-001', 'Av. Borges, 800', 'Porto Alegre/RS'),
('44455566677', 'Sítio', '80020-310', 'Estr. da Prata, 10', 'Curitiba/PR'),
('45645645688', 'Casa', '80240-031', 'Av. Sete, 2000', 'Curitiba/PR'),
('55566677788', 'Casa', '01000-000', 'Av. Paulista, 1000', 'São Paulo/SP'),
('78978978977', 'Trabalho', '90480-000', 'Av. Carlos Gomes, 400', 'Porto Alegre/RS'),
('98798798711', 'Casa', '32210-000', 'Rua Tapajós, 55', 'Contagem/MG'),
('99988877766', 'Casa', '30140-071', 'Rua da Bahia, 500', 'Belo Horizonte/MG');

CREATE TABLE `ITENS_PEDIDO` (
  `Numero_Pedido` int(11) NOT NULL,
  `Codigo_Produto` int(11) NOT NULL,
  `Quantidade` int(11) NOT NULL,
  `Preco_Unitario` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `ITENS_PEDIDO` (`Numero_Pedido`, `Codigo_Produto`, `Quantidade`, `Preco_Unitario`) VALUES
(1001, 101, 1, 7299.00),
(1002, 201, 1, 15499.00),
(1002, 302, 1, 1099.00),
(1003, 301, 2, 2199.00),
(1004, 502, 1, 9599.00),
(1005, 501, 1, 3299.00),
(1006, 602, 1, 1799.00),
(1006, 605, 2, 2199.00),
(1007, 703, 1, 8199.00),
(1008, 202, 1, 10599.00),
(1008, 705, 1, 14599.00),
(1009, 601, 1, 3999.00),
(1010, 303, 3, 2599.00),
(1011, 504, 2, 45999.00);

CREATE TABLE `MARCA` (
  `ID_Marca` int(11) NOT NULL,
  `Nome` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `MARCA` (`ID_Marca`, `Nome`) VALUES
(1, 'Apple'),
(3, 'Asus'),
(4, 'Dell'),
(8, 'Garmin'),
(7, 'JBL'),
(5, 'LG'),
(2, 'Samsung'),
(6, 'Sony');

CREATE TABLE `PEDIDO` (
  `Numero_Pedido` int(11) NOT NULL,
  `Data_Compra` date NOT NULL,
  `Situacao` varchar(50) NOT NULL,
  `CPF_Cliente` varchar(11) NOT NULL,
  `Rotulo_Entrega` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `PEDIDO` (`Numero_Pedido`, `Data_Compra`, `Situacao`, `CPF_Cliente`, `Rotulo_Entrega`) VALUES
(1001, '2026-11-01', 'Concluída', '11122233344', 'Casa'),
(1002, '2026-11-02', 'Enviado', '55566677788', 'Casa'),
(1003, '2026-11-03', 'Concluída', '99988877766', 'Casa'),
(1004, '2026-11-03', 'Pendente', '44455566677', 'Sítio'),
(1005, '2026-11-04', 'Concluída', '22233344455', 'Casa'),
(1006, '2026-11-04', 'Enviado', '12312312399', 'Apto'),
(1007, '2026-11-05', 'Concluída', '98798798711', 'Casa'),
(1008, '2026-11-05', 'Processando', '45645645688', 'Casa'),
(1009, '2026-11-06', 'Concluída', '78978978977', 'Trabalho'),
(1010, '2026-11-06', 'Pendente', '11122233344', 'Trabalho'),
(1011, '2026-11-29', 'Concluída', '11122233344', 'Casa');

CREATE TABLE `PRODUTO` (
  `Codigo_Produto` int(11) NOT NULL,
  `Nome` varchar(150) NOT NULL,
  `Preco_Atual` decimal(10,2) NOT NULL,
  `Estoque` int(11) NOT NULL,
  `ID_Categoria` int(11) NOT NULL,
  `ID_Marca` int(11) NOT NULL
) ;

INSERT INTO `PRODUTO` (`Codigo_Produto`, `Nome`, `Preco_Atual`, `Estoque`, `ID_Categoria`, `ID_Marca`) VALUES
(101, 'iPhone 15 Pro', 7299.00, 15, 1, 1),
(102, 'iPhone 14', 4599.00, 20, 1, 1),
(103, 'Galaxy S24 Ultra', 8199.00, 10, 1, 2),
(104, 'Galaxy Z Fold 5', 11999.00, 5, 1, 2),
(105, 'Zenfone 10', 3899.00, 8, 1, 3),
(201, 'MacBook Pro M3', 15499.00, 8, 2, 1),
(202, 'Dell XPS 13', 10599.00, 10, 2, 4),
(203, 'ROG Zephyrus G14', 12999.00, 6, 2, 3),
(204, 'LG Gram 15', 8599.00, 14, 2, 5),
(205, 'Dell Inspiron 15', 3499.00, 30, 2, 4),
(301, 'AirPods Pro 2', 2199.00, 25, 3, 1),
(302, 'Galaxy Buds 2 Pro', 1099.00, 30, 3, 2),
(303, 'Sony WH-1000XM5', 2599.00, 18, 3, 6),
(304, 'JBL Flip 6', 599.00, 40, 3, 7),
(305, 'Charge 5 Essential', 899.00, 28, 3, 7),
(501, 'Monitor UltraSharp 27\"', 3299.00, 12, 4, 4),
(502, 'Odyssey G9', 9599.00, 5, 4, 2),
(503, 'UltraGear 27\" 144Hz', 1899.00, 18, 4, 5),
(504, 'Pro Display XDR', 45999.00, 0, 4, 1),
(505, 'Smart Monitor M8', 2599.00, 15, 4, 2),
(601, 'Apple Watch Series 9', 3999.00, 20, 5, 1),
(602, 'Galaxy Watch 6', 1799.00, 25, 5, 2),
(603, 'Forerunner 265', 3599.00, 12, 5, 8),
(604, 'Fenix 7 Pro', 6599.00, 7, 5, 8),
(605, 'Apple Watch SE', 2199.00, 22, 5, 1),
(701, 'iPad Pro 12.9\"', 9599.00, 10, 6, 1),
(702, 'iPad Air 5', 5499.00, 15, 6, 1),
(703, 'Galaxy Tab S9 Ultra', 8199.00, 8, 6, 2),
(704, 'Galaxy Tab A8', 1299.00, 35, 6, 2),
(705, 'ROG Flow Z13', 14599.00, 4, 6, 3);

ALTER TABLE `CATEGORIA`
  ADD PRIMARY KEY (`ID_Categoria`),
  ADD UNIQUE KEY `Nome` (`Nome`);

ALTER TABLE `CLIENTE`
  ADD PRIMARY KEY (`CPF`),
  ADD UNIQUE KEY `Email` (`Email`);

ALTER TABLE `ENDERECO`
  ADD PRIMARY KEY (`CPF_Cliente`,`Rotulo`);

ALTER TABLE `ITENS_PEDIDO`
  ADD PRIMARY KEY (`Numero_Pedido`,`Codigo_Produto`),
  ADD KEY `FK_Itens_Produto` (`Codigo_Produto`);

ALTER TABLE `MARCA`
  ADD PRIMARY KEY (`ID_Marca`),
  ADD UNIQUE KEY `Nome` (`Nome`);

ALTER TABLE `PEDIDO`
  ADD PRIMARY KEY (`Numero_Pedido`),
  ADD KEY `FK_Pedido_Endereco` (`CPF_Cliente`,`Rotulo_Entrega`);

ALTER TABLE `PRODUTO`
  ADD PRIMARY KEY (`Codigo_Produto`),
  ADD KEY `FK_Produto_Categoria` (`ID_Categoria`),
  ADD KEY `FK_Produto_Marca` (`ID_Marca`);

ALTER TABLE `CATEGORIA`
  MODIFY `ID_Categoria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

ALTER TABLE `MARCA`
  MODIFY `ID_Marca` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;


ALTER TABLE `ENDERECO`
  ADD CONSTRAINT `FK_Endereco_Cliente` FOREIGN KEY (`CPF_Cliente`) REFERENCES `CLIENTE` (`CPF`) ON DELETE CASCADE ON UPDATE CASCADE;


ALTER TABLE `ITENS_PEDIDO`
  ADD CONSTRAINT `FK_Itens_Pedido` FOREIGN KEY (`Numero_Pedido`) REFERENCES `PEDIDO` (`Numero_Pedido`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `FK_Itens_Produto` FOREIGN KEY (`Codigo_Produto`) REFERENCES `PRODUTO` (`Codigo_Produto`) ON UPDATE CASCADE;


ALTER TABLE `PEDIDO`
  ADD CONSTRAINT `FK_Pedido_Endereco` FOREIGN KEY (`CPF_Cliente`,`Rotulo_Entrega`) REFERENCES `ENDERECO` (`CPF_Cliente`, `Rotulo`) ON UPDATE CASCADE;


ALTER TABLE `PRODUTO`
  ADD CONSTRAINT `FK_Produto_Categoria` FOREIGN KEY (`ID_Categoria`) REFERENCES `CATEGORIA` (`ID_Categoria`) ON UPDATE CASCADE,
  ADD CONSTRAINT `FK_Produto_Marca` FOREIGN KEY (`ID_Marca`) REFERENCES `MARCA` (`ID_Marca`) ON UPDATE CASCADE;
COMMIT;
