
# Projeto de Banco de Dados: Sistema de Gestão para Biblioteca "Saber & Cia"

Este repositório contém os scripts SQL para a criação e manipulação do banco de dados do projeto "Saber & Cia", desenvolvido como parte da Experiência Prática da disciplina de Modelagem de Banco de Dados.

## 📖 Descrição do Minimundo

O projeto consiste em um sistema para gerenciar de forma eficiente o acervo de livros e o processo de empréstimos e devoluções da biblioteca "Saber & Cia", facilitando o controle para os bibliotecários e a busca por obras para os leitores.

## ⚙️ Estrutura do Banco de Dados

O banco de dados é composto por 5 tabelas principais, normalizadas até a Terceira Forma Normal (3FN):

-   **AUTOR**: Armazena os dados dos autores dos livros.
-   **EDITORA**: Armazena os dados das editoras.
-   **LEITOR**: Armazena os dados dos membros da biblioteca.
-   **LIVRO**: Armazena os dados dos livros do acervo, relacionando-se com `AUTOR` e `EDITORA`.
-   **EMPRESTIMO**: Registra as transações de empréstimos, conectando `LIVRO` e `LEITOR`.

## 🗂️ Arquivos SQL

Os scripts foram organizados em ordem lógica de execução:

1.  **`01_schema.sql`**: Script de **DDL (Data Definition Language)**. Contém os comandos `CREATE TABLE` para construir a estrutura de todas as tabelas, definindo colunas, tipos de dados, chaves primárias (PK) e chaves estrangeiras (FK) para garantir a integridade referencial.

2.  **`02_inserts.sql`**: Script de **DML (Data Manipulation Language)**. Contém os comandos `INSERT INTO` para popular o banco de dados com dados de exemplo (autores, editoras, leitores, livros e empréstimos).

3.  **`03_queries.sql`**: Script de **DML**. Contém uma variedade de comandos `SELECT` para realizar consultas no banco de dados. Inclui exemplos de filtros com `WHERE`, ordenação com `ORDER BY` e junção de tabelas com `JOIN`.

4.  **`04_updates_deletes.sql`**: Script de **DML**. Contém exemplos de comandos `UPDATE` para modificar registros existentes e `DELETE` para remover registros, ambos utilizando cláusulas `WHERE` para garantir a precisão das operações.

## 🚀 Como Executar os Scripts

Para recriar e testar o banco de dados, siga os passos abaixo utilizando um SGBD como **PostgreSQL** (via PGAdmin) ou **MySQL** (via Workbench). Os scripts foram escritos em um padrão SQL genérico, mas podem necessitar de pequenos ajustes dependendo do SGBD escolhido.

1.  **Crie um novo banco de dados** (ex: `biblioteca_db`).
2.  **Execute o script `01_schema.sql`** para criar a estrutura das tabelas.
3.  **Execute o script `02_inserts.sql`** para popular o banco de dados com dados iniciais.
4.  **Execute o script `03_queries.sql`** para testar as consultas e verificar se os dados foram inseridos corretamente.
5.  **Execute o script `04_updates_deletes.sql`** para testar as operações de modificação e exclusão de dados.

Após a execução, o banco de dados estará totalmente funcional e pronto para uso.
