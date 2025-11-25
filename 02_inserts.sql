

INSERT INTO AUTOR (nome, nacionalidade) VALUES
('George Orwell', 'Britânico'),
('Machado de Assis', 'Brasileiro'),
('J.K. Rowling', 'Britânico'),
('Gabriel García Márquez', 'Colombiano');

-- Inserindo editoras
INSERT INTO EDITORA (nome) VALUES
('Companhia das Letras'),
('Rocco'),
('Record'),
('Penguin Books');

-- Inserindo leitores
INSERT INTO LEITOR (nome, email, telefone) VALUES
('Ana Silva', 'ana.silva@email.com', '11-98765-4321'),
('Bruno Costa', 'bruno.costa@email.com', '21-91234-5678'),
('Carla Dias', 'carla.dias@email.com', '31-95555-8888');

-- Inserindo livros
INSERT INTO LIVRO (titulo, genero, ano_publicacao, id_autor, id_editora) VALUES
('1984', 'Ficção Distópica', 1949, 1, 4),
('Dom Casmurro', 'Romance', 1899, 2, 1),
('Harry Potter e a Pedra Filosofal', 'Fantasia', 1997, 3, 2),
('Cem Anos de Solidão', 'Realismo Mágico', 1967, 4, 3);

-- Inserindo empréstimos
-- Empréstimo 1: Ana pegou '1984' e já devolveu
INSERT INTO EMPRESTIMO (data_emprestimo, data_devolucao_prevista, data_devolucao_efetiva, id_livro, id_leitor) VALUES
('2025-10-01', '2025-10-15', '2025-10-14', 1, 1);

-- Empréstimo 2: Bruno pegou 'Dom Casmurro' e ainda não devolveu
INSERT INTO EMPRESTIMO (data_emprestimo, data_devolucao_prevista, id_livro, id_leitor) VALUES
('2025-11-10', '2025-11-24', 2, 2);

-- Empréstimo 3: Ana pegou 'Harry Potter' e está com ele
INSERT INTO EMPRESTIMO (data_emprestimo, data_devolucao_prevista, id_livro, id_leitor) VALUES
('2025-11-15', '2025-11-29', 3, 1);
