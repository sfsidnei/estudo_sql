-- Registro de estudo, semana 1.
-- Mostra o que eu fiz, na ordem, incluindo as correções.
-- Não roda de novo do começo ao fim: falta o CREATE TABLE
-- (feito antes, à parte) e alguns comandos só funcionam uma vez.

-- Escolhe o banco onde os comandos abaixo vão rodar
USE sql_semana1;

-- Insere 10 produtos de uma vez na tabela produtos
-- Texto e data vão entre aspas simples, número não
INSERT INTO produtos (id, nome, cor, preco,data_cadastro)
VALUES (1, 'calca', 'preto', 85.00, '2026-12-03' ),
	   (2, 'bermuda', 'amarelo', 55.90, '2026-10-18'),
	   (3, 'camiseta', 'branco', 62.50,'2026-09-01'),
	   (4, 'tenis', 'cinza', 129.90, '2025-07-30'),
	   (5, 'blusa', 'preto', 160.0, '2026-11-16'),
	   (6, 'chinelo','verde', 48.00, '2025-02-11'),
	   (7, 'sapato', 'preto', 220.00, '2022-06-22'),
	   (8, 'camisa', 'vermelho', 135.50, '2026-01-04'),
	   (9, 'meia', 'branco', 18.90, '2025-12-17'),
	   (10, 'cueca', 'cinza', 25.00, '2026-09-27');

	   -- Mostra todas as colunas e linhas da tabela, para conferir
	   SELECT * FROM produtos;

	   -- Corrige o tipo da coluna preco: estava sem casas decimais
	   -- e os centavos foram arredondados. DECIMAL(10,2) = até 10 dígitos, 2 depois da vírgula
	   ALTER TABLE produtos ALTER COLUMN preco DECIMAL(10,2);

	   -- Regrava os 5 preços que tinham sido arredondados
	   -- O WHERE id = ... escolhe qual linha muda (sem ele, mudaria a tabela toda)
	   UPDATE produtos SET preco = 55.90 WHERE id = 2;
       UPDATE produtos SET preco = 62.50 WHERE id = 3;
       UPDATE produtos SET preco = 129.90 WHERE id = 4;
       UPDATE produtos SET preco = 135.50 WHERE id = 8;
       UPDATE produtos SET preco = 18.90 WHERE id = 9;

	   -- Adiciona a coluna tamanho (texto de até 10 caracteres)
	   -- VARCHAR porque mistura letra (P, M, G) e número (38, 42)
	   -- Os 10 produtos ficam com NULL nela até serem preenchidos
	   ALTER TABLE produtos ADD tamanho VARCHAR(10);

	   -- Preenche o tamanho de cada produto, um por id
	   -- 'U' = tamanho único (meia)
	   UPDATE produtos SET tamanho = '42' WHERE id = 1;
       UPDATE produtos SET tamanho = '38' WHERE id = 2;
	   UPDATE produtos SET tamanho = 'M' WHERE id = 3;
       UPDATE produtos SET tamanho = '44' WHERE id = 4;
	   UPDATE produtos SET tamanho = 'G' WHERE id = 5;
       UPDATE produtos SET tamanho = '34' WHERE id = 6;
	   UPDATE produtos SET tamanho = '42' WHERE id = 7;
       UPDATE produtos SET tamanho = 'P' WHERE id = 8;
	   UPDATE produtos SET tamanho = 'U' WHERE id = 9;
       UPDATE produtos SET tamanho = 'GG' WHERE id = 10;

	 