-- 1. Criação do Banco de Dados
CREATE DATABASE sistema_vendas;
USE sistema_vendas;

-- 2. Criação das Tabelas e Atributos
CREATE TABLE produtos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(10, 2) NOT NULL,
    estoque INT NOT NULL
);

-- Tabela de log para registrar as inserções automaticamente via Trigger
CREATE TABLE log_produtos (
    id_log INT AUTO_INCREMENT PRIMARY KEY,
    produto_id INT,
    nome_produto VARCHAR(100),
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 3. Criação do Trigger (Gatilho)
-- Este trigger é ativado AUTOMATICAMENTE sempre que um novo produto é inserido (INSERT)
DELIMITER $$

CREATE TRIGGER depois_de_cadastrar_produto
AFTER INSERT ON produtos
FOR EACH ROW
BEGIN
    INSERT INTO log_produtos (produto_id, nome_produto)
    VALUES (NEW.id, NEW.nome);
END$$

DELIMITER ;

-- 4. Teste Prático do Sistema
-- Inserindo produtos na tabela principal
INSERT INTO produtos (nome, preco, estoque) VALUES ('Notebook Dell', 4500.00, 10);
INSERT INTO produtos (nome, preco, estoque) VALUES ('Mouse Sem Fio', 150.00, 50);

-- 5. Verificação dos Resultados
-- Veja que os produtos foram cadastrados:
SELECT * FROM produtos;

-- Veja que a tabela de log foi preenchida AUTOMATICAMENTE pelo Trigger:
SELECT * FROM log_produtos;