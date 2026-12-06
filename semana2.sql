-- Registro de estudo, semana 2: filtros com WHERE na tabela produtos

USE sql_semana1;

-- 1. Produtos de cor preto
-- Texto vai entre aspas simples
SELECT * FROM produtos WHERE cor = 'preto';

-- 2. Produtos com preço acima de 100
-- Número não leva aspas. O > deixa de fora quem custa exatamente 100
SELECT * FROM produtos WHERE preco > 100;

-- 3. Produtos pretos E com preço de 100 ou mais
-- AND exige as duas condições ao mesmo tempo
-- Atenção: >= inclui o 100. Para "acima de 100" o certo seria >
SELECT * FROM produtos WHERE cor = 'preto' AND preco >= 100;

-- 4. Produtos de cor branco OU cinza
-- OR aceita quem cumpre uma das duas. A coluna cor se repete nas duas condições
SELECT * FROM produtos WHERE cor = 'branco' OR cor = 'cinza';

-- 5. Produtos cadastrados em 2026
-- >= primeiro dia do ano e < primeiro dia do ano seguinte pega o ano inteiro, até 31/12
-- Data vai entre aspas simples, no formato AAAA-MM-DD
SELECT * FROM produtos WHERE data_cadastro >= '2026-01-01' AND data_cadastro < '2027-01-01';