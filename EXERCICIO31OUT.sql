CREATE DATABASE EMPRESA_JOIN2;
USE EMPRESA_JOIN2;

CREATE TABLE DEPARTAMENTO(
ID BIGINT PRIMARY KEY auto_increment,
NOME VARCHAR(255)
);
#-------------------------------------------------------------------------------
CREATE TABLE FUNCIONARIO(
ID INT PRIMARY KEY auto_increment,
SALARIO DECIMAL(10,2),
NOME VARCHAR(100),
ID_DEPARTAMENTO BIGINT, 
FOREIGN KEY (ID_DEPARTAMENTO ) REFERENCES DEPARTAMENTO (ID)
);
#------------------------------------------------------------------------------
CREATE TABLE DEPENDENTE(
ID INT PRIMARY KEY auto_increment,
NOME VARCHAR(100),
ID_FUNCIONARIO INT,
FOREIGN KEY (ID_FUNCIONARIO) REFERENCES FUNCIONARIO (ID)
);
#-------------------------------------------------------------------------------
#ID DE 1 A 5
INSERT INTO DEPARTAMENTO (NOME)
VALUE ('MARKETING'),
	  ('RH'),
      ('PRODUÇÃO'),
      ('FINANCEIRO'),
      ('LOGÍSTICA');
      
      SELECT * FROM DEPARTAMENTO;
#-------------------------------------------------------------------------------  
#ID DE 6 A 10    
INSERT INTO FUNCIONARIO (ID, SALARIO, NOME, ID_DEPARTAMENTO)
VALUE (1, 2000.00, 'LARISSA', 1),
	  (2, 3000.00, 'ADELINE',2),
      (3, 2500.00, 'JOÃO',3),
      (4, 4500.0, 'PEDRO',4),
      (5, 3400.00, 'JULIANA',5);
      
      SELECT * FROM FUNCIONARIO;
      
      DELETE FROM funcionario
      WHERE ID = 1;
      DELETE FROM funcionario
      WHERE ID = 2;
      DELETE FROM funcionario
      WHERE ID = 3;
      DELETE FROM funcionario
      WHERE ID = 4;
      DELETE FROM funcionario
      WHERE ID = 5;
      
#------------------------------------------------------------------------------   
# ID DE 11 A 15   
INSERT INTO DEPENDENTE(NOME, ID_FUNCIONARIO)
VALUES ('ANNA', 6),
	  ('LUANA', 9),
      ('LUCAS', 9),
      ('LIVIA', 9),
      ('PIERRE', 10);

      SELECT * FROM DEPENDENTE;
#------------------------------------------------------------------------------

SELECT F.NOME, COUNT(D.ID) AS QUANTIDADE_DEPENDENTES
FROM FUNCIONARIO F
INNER JOIN DEPENDENTE D
ON F.ID = D.ID_FUNCIONARIO
GROUP BY F.NOME
HAVING COUNT(D.ID) >= 2;
#-----------------------------------------------------------------------------

SELECT F.NOME AS NOME_FUNCIONARIO, D.NOME AS NOME_DEPARTAMENTO
FROM FUNCIONARIO F
INNER JOIN DEPARTAMENTO D
ON D.ID = F.ID_DEPARTAMENTO
ORDER BY NOME_FUNCIONARIO ASC;