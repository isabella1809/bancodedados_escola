--Comando que cria um novo banco de dados no SSMS
CREATE DATABASE db_escola_M;

--Comando que separa em blocos, executando em ordem sequencial
GO
USE db_escola_M;

--Comando que cria tabela
CREATE TABLE tb_escola(
   id        INT             IDENTITY(1,1)   PRIMARY KEY 
  ,nome      NVARCHAR(255)   NOT NULL
  ,endereco  NVARCHAR(255)   NOT NULL
);
GO
--comando para consultar tabelas
SELECT * FROM tb_escola;

--TABELA ALUNO
CREATE TABLE tb_aluno(
   id         INT              IDENTITY(1,1)   PRIMARY KEY
  ,nome       NVARCHAR(255)                    NOT NULL
  ,cpf        NCHAR(11)        UNIQUE          NOT NULL
  ,matricula  NVARCHAR(10)     UNIQUE          NOT NULL
  ,data_nasc  DATE                             NOT NULL
  ,id_escola  INT                              NOT NULL 

  ,FOREIGN KEY (id_escola) REFERENCES tb_escola(id)
);

--TABELA PROVA
CREATE TABLE tb_prova(
  id               INT             IDENTITY(1,1)    PRIMARY KEY
 ,nome_professor   NVARCHAR(255)    UNIQUE          NOT NULL
 ,Data_prova       DATE                             NOT NULL
 ,Materias         NVARCHAR(100)                    NOT NULL
 ,duracacao        TIME                             NOT NULL
 ,nota             DECIMAL          UNIQUE           NOT NULL
 ,id_aluno       INT                              NOT NULL
 

 ,FOREIGN KEY (id_aluno)  REFERENCES  tb_aluno(id)
);

SELECT * FROM tb_prova;
 
--TABELA TURMA
CREATE TABLE tb_turma(
    id             INT            IDENTITY(1,1)      PRIMARY KEY
   ,NumeroSala     INT                               NOT NULL
   ,Serie          NVARCHAR(10)                      NOT NULL
   ,Periodo        NVARCHAR(10)                      NOT NULL
   ,nome_turma     NVARCHAR(100)                     NOT NULL
   ,id_escola       INT                              NOT NULL
   
   FOREIGN KEY (id_escola) REFERENCES tb_escola(id)
);

SELECT * FROM tb_turma;

--TABELA TURMAPROVA
CREATE TABLE tb_turma_prova(
    id_turma       INT                NOT NULL
    ,id_prova       INT                NOT NULL

    PRIMARY KEY (id_turma, id_prova)
);

SELECT * FROM  tb_turma_prova;
