--Comando para usar um banco ja criado
USE db_escola_M;

--COMANDO PARA INSERIR UM NOVO REGISTRO 
INSERT INTO tb_escola(nome, endereco)
VALUES('Moura Branco' , 'rua tapajós, 1085 - olímpico');

SELECT * FROM tb_escola;

--REGISTRO NA TABELA ALUNO 
INSERT INTO  tb_aluno(nome, cpf, data_nasc, matricula, id_escola)
VALUES
('Nathalia','81599873826', '2009/01/30', 'oq5hc27rp1',1),
('joào','76295938051', '2008/10/10', 'jYyH2WPCye',1);

INSERT INTO  tb_aluno(nome, cpf, data_nasc, matricula, id_escola)
VALUES
('maria','43642579445', '2010/11/25', 'eswhao8910',1),
('pedro','62468761151', '2010/10/29', 'pedro55448',1),
('isabella','56434441866', '2008/09/18', 'bellaisa18',1),
('geovanna','34678889572', '2008/09/18', 'ge123ovana',1),
('amanda','23111557942', '2008/09/18', 'daik146ama',1);

SELECT * FROM tb_aluno;

--REGISTRO NA TABELA TURMA
INSERT INTO tb_turma(NumeroSala, Serie, Periodo, nome_turma, id_escola)
VALUES
(201,2,'manha','2 Ano a', 1),
(202,1, 'tarde','1 Ano B',1),
(202,2, 'noite','2 Ano B',1);

SELECT * FROM tb_turma;

--REGISTRO NA TABELA PROVA
INSERT INTO tb_prova(nome_professor, Data_prova, Materias, duracacao, nota,id_aluno)
VALUES

('sandra', '2025/03/08','matematica','01:00:00',100.0,1),
('jana', '2025/08/18','biologia','02:00:00',900.0,1);

SELECT * FROM tb_prova;

INSERT INTO tb_turma_prova(id_turma , id_prova )
VALUES
(3,1),
(3,2);

SELECT * FROM tb_turma_prova;


UPDATE tb_aluno
SET nome ='nicole'
WHERE cpf = '56434441866';



--COMANDO QUE EXCLUI UM REGISTRO
DELETE FROM tb_aluno
WHERE matricula ='ge123ovana';


SELECT * FROM tb_aluno;
