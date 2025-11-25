


-- Consulta 1: Listar todos os livros e seus respectivos autores e editoras.
-- Usa JOIN para combinar informações de três tabelas.
SELECT
    l.titulo AS "Título do Livro",
    a.nome AS "Autor",
    e.nome AS "Editora"
FROM LIVRO l
JOIN AUTOR a ON l.id_autor = a.id_autor
JOIN EDITORA e ON l.id_editora = e.id_editora;


-- Consulta 2: Listar todos os empréstimos que ainda não foram devolvidos (empréstimos ativos).
-- Usa WHERE para filtrar por um campo nulo.
SELECT
    le.nome AS "Nome do Leitor",
    li.titulo AS "Título do Livro",
    em.data_emprestimo AS "Data do Empréstimo",
    em.data_devolucao_prevista AS "Data de Devolução"
FROM EMPRESTIMO em
JOIN LIVRO li ON em.id_livro = li.id_livro
JOIN LEITOR le ON em.id_leitor = le.id_leitor
WHERE em.data_devolucao_efetiva IS NULL;


-- Consulta 3: Listar os empréstimos de uma leitora específica (Ana Silva).
-- Usa WHERE para filtrar por nome e ORDER BY para ordenar os resultados.
SELECT
    li.titulo AS "Título do Livro",
    em.data_emprestimo AS "Data do Empréstimo"
FROM EMPRESTIMO em
JOIN LIVRO li ON em.id_livro = li.id_livro
JOIN LEITOR le ON em.id_leitor = le.id_leitor
WHERE le.nome = 'Ana Silva'
ORDER BY em.data_emprestimo DESC;


-- Consulta 4: Contar quantos livros cada autor tem na biblioteca.
-- Usa GROUP BY para agrupar por autor e COUNT para contar os livros.
SELECT
    a.nome AS "Autor",
    COUNT(l.id_livro) AS "Quantidade de Livros"
FROM AUTOR a
LEFT JOIN LIVRO l ON a.id_autor = l.id_autor
GROUP BY a.nome
ORDER BY "Quantidade de Livros" DESC;
