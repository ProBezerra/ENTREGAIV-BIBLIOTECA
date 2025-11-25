

CREATE TABLE AUTOR (
    id_autor SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    nacionalidade VARCHAR(50)
);

-- Tabela para armazenar as editoras dos livros
CREATE TABLE EDITORA (
    id_editora SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);

-- Tabela para armazenar os leitores da biblioteca
CREATE TABLE LEITOR (
    id_leitor SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    telefone VARCHAR(20)
);

-- Tabela para armazenar os livros do acervo
CREATE TABLE LIVRO (
    id_livro SERIAL PRIMARY KEY,
    titulo VARCHAR(255) NOT NULL,
    genero VARCHAR(50),
    ano_publicacao INT,
    id_autor INT NOT NULL,
    id_editora INT NOT NULL,
    CONSTRAINT fk_autor FOREIGN KEY (id_autor) REFERENCES AUTOR(id_autor),
    CONSTRAINT fk_editora FOREIGN KEY (id_editora) REFERENCES EDITORA(id_editora)
);

-- Tabela para registrar os empréstimos de livros
CREATE TABLE EMPRESTIMO (
    id_emprestimo SERIAL PRIMARY KEY,
    data_emprestimo DATE NOT NULL,
    data_devolucao_prevista DATE NOT NULL,
    data_devolucao_efetiva DATE, -- Pode ser nulo se o livro ainda não foi devolvido
    id_livro INT NOT NULL,
    id_leitor INT NOT NULL,
    CONSTRAINT fk_livro FOREIGN KEY (id_livro) REFERENCES LIVRO(id_livro),
    CONSTRAINT fk_leitor FOREIGN KEY (id_leitor) REFERENCES LEITOR(id_leitor)
);
