


-- Update 1: Registrar a devolução do livro 'Dom Casmurro' pelo leitor Bruno Costa.
UPDATE EMPRESTIMO
SET data_devolucao_efetiva = '2025-11-22'
WHERE id_livro = 2 AND id_leitor = 2 AND data_devolucao_efetiva IS NULL;
-- (id_livro = 2 é 'Dom Casmurro', id_leitor = 2 é 'Bruno Costa')


-- Update 2: Corrigir o ano de publicação do livro '1984'.
UPDATE LIVRO
SET ano_publicacao = 1949
WHERE titulo = '1984';


-- Update 3: Atualizar o telefone de um leitor.
UPDATE LEITOR
SET telefone = '11-99999-9999'
WHERE email = 'ana.silva@email.com';


-- === COMANDOS DELETE ===

-- Delete 1: Remover um leitor que não possui mais empréstimos.
-- Primeiro, vamos adicionar um leitor para poder removê-lo sem violar restrições.
INSERT INTO LEITOR (nome, email, telefone) VALUES ('Carlos Souza', 'carlos.souza@email.com', '41-98877-6655');
-- Agora, removemos o leitor recém-criado.
DELETE FROM LEITOR
WHERE email = 'carlos.souza@email.com';


-- Delete 2: Remover um autor que não possui livros cadastrados no sistema.
INSERT INTO AUTOR (nome, nacionalidade) VALUES ('Autor a ser Removido', 'Desconhecida');
DELETE FROM AUTOR
WHERE nome = 'Autor a ser Removido';


-- Delete 3: Remover um empréstimo antigo que já foi concluído.
-- (Neste caso, o empréstimo do livro '1984' pela Ana Silva)
DELETE FROM EMPRESTIMO
WHERE id_emprestimo = 1;
-- (id_emprestimo = 1 é o primeiro empréstimo que inserimos)

