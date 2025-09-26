USE Atividade1;

-- Por Utilmo criar table aluno: --
CREATE TABLE Aluno (
    id_aluno INTEGER PRIMARY KEY,
    nome VARCHAR(50),
    matricula INTEGER,
    id_curso INTEGER,
    CONSTRAINT FK_Aluno_Curso FOREIGN KEY (id_curso) REFERENCES Curso(id_curso)
);

-- Primeiro criar table curso: --
CREATE TABLE Curso(
	id_curso INTEGER PRIMARY KEY,
	nome VARCHAR (50),
	turno VARCHAR(30)
);

-- Segundo Criar table disciplina: --
CREATE TABLE Disciplina (
    id_disc INTEGER PRIMARY KEY,
    nome VARCHAR(50),
    carga_hora INTEGER,
    id_curso INTEGER,
    CONSTRAINT FK_Disciplina_Curso FOREIGN KEY (id_curso) REFERENCES Curso(id_curso)

);

-- 1. Alterar as tabelas para inserir colunas: --
ALTER TABLE Curso
ADD ano INTEGER;
ALTER TABLE Disciplina
ADD sala VARCHAR(20);


--2. Inserir cursos: --
INSERT INTO Curso (id_curso, nome, turno, ano) VALUES
(1, 'info', 'manhã', 2025),
(2, 'eletro', 'tarde', 2025),
(3, 'mec', 'manhã', 2025);

-- 3. Inserir disciplinas: --
INSERT INTO Disciplina (id_disc, nome, carga_hora, id_curso, sala) VALUES
(1, 'poo', 60, 1, 'A101'),
(2, 'bd', 60, 1, 'A102'),
(3, 'digital', 60, 2, 'B201'),
(4, 'analógica', 60, 2, 'B202'),
(5, 'des_tec', 60, 3, 'C301'),
(6, 'usinagem', 60, 3, 'C302');

-- 4. Inserir 3 alunos: --
INSERT INTO Aluno (id_aluno, nome, matricula, id_curso) VALUES
(1, 'Ana', 1001, 1),
(2, 'Bruno', 1002, 2),
(3, 'Carla', 1003, 3);

-- 5. Alterar todas as cargas horárias para 90: -- 
UPDATE Disciplina
SET carga_hora = 90;


-- 6 Realize as seguintes consultas:​ --

-- Todos os nomes dos alunos do curso ‘info’:
SELECT a.nome
FROM Aluno a
JOIN Curso c ON a.id_curso = c.id_curso
WHERE c.nome = 'info';

-- Todos os alunos que fazem a disciplina ‘poo’: --
SELECT a.nome
FROM Aluno a
JOIN Disciplina d ON a.id_curso = d.id_curso
WHERE d.nome = 'poo';

-- Todos os cursos que possuem a disciplina ‘bd’: --
SELECT DISTINCT c.nome
FROM Curso c
JOIN Disciplina d ON c.id_curso = d.id_curso
WHERE d.nome = 'bd';

-- Todas as disciplinas que são do curso ‘info’ e os dados desse curso: --
SELECT d.*, c.*
FROM Disciplina d
JOIN Curso c ON d.id_curso = c.id_curso
WHERE c.nome = 'info';

-- Todas as matrículas dos alunos de ‘info’ e ‘eletro’: --
SELECT a.matricula
FROM Aluno a
JOIN Curso c ON a.id_curso = c.id_curso
WHERE c.nome IN ('info', 'eletro');

-- Todos os nomes dos alunos e seus cursos: --
SELECT a.nome AS aluno, c.nome AS curso
FROM Aluno a
JOIN Curso c ON a.id_curso = c.id_curso;

-- Todos os nomes de cursos com os nomes das suas disciplinas e carga horária: --
SELECT c.nome AS curso, d.nome AS disciplina, d.carga_hora
FROM Curso c
JOIN Disciplina d ON c.id_curso = d.id_curso;

-- Os nomes dos alunos e os nomes das suas disciplinas em ordem alfabética: --
SELECT a.nome AS aluno, d.nome AS disciplina
FROM Aluno a
JOIN Disciplina d ON a.id_curso = d.id_curso
ORDER BY a.nome, d.nome;







