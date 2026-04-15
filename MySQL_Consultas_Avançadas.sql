-- 1. Criar o banco de dados
CREATE DATABASE treinamento_senai;
USE treinamento_senai;

-- 2. Criar a tabela de clientes [cite: 43, 60]
CREATE TABLE clientes_estudantes (
    id_cliente INT PRIMARY KEY,
    nome VARCHAR(100)
);

-- 3. Criar a tabela de pedidos [cite: 47]
CREATE TABLE pedidos (
    id_pedido INT PRIMARY KEY,
    id_clientes_estudantes INT,
    valor_total DECIMAL(10, 2)
);

-- 4. Inserir dados iniciais para os exercícios [cite: 44, 48, 61]
INSERT INTO clientes_estudantes (id_cliente_estudantes, nome) VALUES (1, 'João Silva'), (2, 'Maria Souza'), (3, 'Ana Oliveira'); -- Ana não terá pedidos para testar o LEFT JOIN [cite: 61, 69]

INSERT INTO pedidos (id_pedido, id_cliente, valor_total) VALUES (101, 1, 150.00), (102, 2, 200.00);

-- 1. INNER JOIN: Retorna apenas registros com correspondência em ambas as tabelas.
SELECT clientes_estudantes.nome, pedidos.valor_total
FROM clientes_estudantes
INNER JOIN pedidos ON clientes_estudantes.id_cliente = pedidos.id_cliente;

-- 2. LEFT JOIN: Retorna todos os clientes, mesmo os que não têm pedidos (exibirá NULL).
SELECT clientes_estudantes.nome, pedidos.valor_total
FROM clientes_estudantes
LEFT JOIN pedidos ON clientes_estudantes.id_cliente = pedidos.id_cliente;

-- 3. RIGHT JOIN: Retorna todos os pedidos e seus respectivos clientes.
SELECT clientes_estudantes.nome, pedidos.valor_total
FROM clientes_estudantes
RIGHT JOIN pedidos ON clientes_estudantes.id_cliente = pedidos.id_cliente;

-- 4. FULL OUTER JOIN (Emulação): Como o MySQL não possui suporte nativo, usamos o UNION entre o LEFT e o RIGHT JOIN.
SELECT clientes_estudantes.nome, pedidos.valor_total FROM clientes_estudantes
LEFT JOIN pedidos ON clientes_estudantes.id_cliente = pedidos.id_cliente
UNION
SELECT clientes_estudantes.nome, pedidos.valor_total FROM clientes_estudantes
RIGHT JOIN pedidos ON clientes_estudantes.id_cliente = pedidos.id_cliente;

-- Subconsultas e Agregações - 5. Subconsulta Simples em SELECT: Encontra o nome de quem fez o maior pedido.
SELECT nome FROM clientes_estudantes
WHERE id_cliente = (SELECT id_cliente FROM pedidos ORDER BY valor_total DESC LIMIT 1);

-- 6. Subconsulta Simples em INSERT: Adiciona um novo pedido de 500.00 para o cliente que já possui o maior pedido atual.
INSERT INTO pedidos (id_cliente_estudantes, valor_total)
VALUES ((SELECT id_cliente_estudantes FROM pedidos ORDER BY valor_total DESC LIMIT 1), 500.00);

-- 7. Subconsulta Correlacionada: Uma consulta que depende da principal para cada linha.
SELECT nome, (SELECT SUM(valor_total) FROM pedidos WHERE pedidos.id_cliente = clientes_estudantes.id_cliente) AS total_pedidos
FROM clientes_estudantes;

-- 8. Função COUNT: Conta o volume total de registros na tabela de pedidos.
 SELECT COUNT(*) AS total_pedidos FROM pedidos;
 
 -- 9. GROUP BY: Agrupa os valores somados por nome de cliente.
SELECT clientes_estudantes.nome, SUM(pedidos.valor_total) AS total_vendas
FROM clientes_estudantes
JOIN pedidos ON clientes_estudantes.id_cliente = pedidos.id_cliente
GROUP BY clientes_estudantes.nome
HAVING total_vendas > 200;

-- 10. GROUP BY com HAVING: Filtra os grupos após a agregação (apenas vendas > 200).
SELECT clientes_estudantes.nome, SUM(pedidos.valor_total) AS total_vendas
FROM clientes_estudantes
JOIN pedidos ON clientes_estudantes.id_cliente = pedidos.id_cliente
GROUP BY clientes_estudantes.nome
HAVING total_vendas > 200;

