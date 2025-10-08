USE db_escola_M;

--irá exibir somente  as colunas  personalizadas
SELECT id,nome FROM tb;

--SELECT TOP LIMITA A QUANTIDADE DE REGISTROS
SELECT TOP 3 nome FROM tb_aluno; 

--exibir somente 3 registros do mais recente para o mens recentes 
SELECT TOP 3 nome 
FROM tb_aluno
ORDER BY id DESC;


SELECT nome_turma
FROM tb_turma
WHERE periodo = 'manha'


SELECT * FROM tb_prova
WHERE nome_professor = 'sandra';

 
SELECT nota
FROM tb_prova
WHERE nome_professor = 'sandra'

SELECT COUNT (cpf) AS qtd_total_alunos FROM tb_aluno


SELECT COUNT(id_aluno) AS qtd_alunos
FROM tb_prova
WHERE Materias = 'biologia';

SELECT MIN(data_nasc) AS maior_data FROM tb_aluno;

SELECT MAX(data_nasc) AS menor_data FROM tb_aluno;


SELECT SUM(id) FROM tb_turma;

SELECT AVG(nota) AS media FROM tb_prova;

SELECT MAX(data_nasc) AS mais_novos, id 
FROM tb_aluno
GROUP BY id 
ORDER BY mais_novos DESC;