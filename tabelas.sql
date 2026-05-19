-- Criar tabela de produtos
CREATE TABLE produtos (
    id_produto INT AUTO_INCREMENT PRIMARY KEY,
    nome_produto VARCHAR(100) NOT NULL,
    preco DECIMAL(10,2) NOT NULL
);

-- Criar tabela de compras/vendas
CREATE TABLE compras (
    id_compra INT AUTO_INCREMENT PRIMARY KEY,
    id_produto INT,
    quantidade INT NOT NULL,
    data_compra DATE NOT NULL,
    FOREIGN KEY (id_produto) REFERENCES produtos(id_produto)
);

INSERT INTO produtos (nome_produto, preco) VALUES 
('Notebook', 3500.00), ('Smartphone', 1500.00), ('Teclado', 150.00);
INSERT INTO compras (id_produto, quantidade, data_compra) VALUES 
(1, 2, '2026-05-18'), -- 2 Notebooks ontem
(2, 5, '2026-05-19'), -- 5 Smartphones hoje
(3, 10, '2026-05-19'),-- 10 Teclados hoje
(1, 1, '2026-05-19'); -- +1 Notebook hoje
DELIMITER $$

CREATE PROCEDURE RelatorioDiarioCompras()
BEGIN
    SELECT 
        data_compra AS 'Data',
        SUM(quantidade) AS 'Total de Produtos Comprados'
    FROM 
        compras
    GROUP BY 
        data_compra
    ORDER BY 
        data_compra DESC;
END $$

DELIMITER ;