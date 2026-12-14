# 📚 Biblioteca 5by5

Projeto de banco de dados desenvolvido durante o programa de estágio da 5by5, com o objetivo de aplicar conhecimentos de SQL Server, modelagem relacional e procedimentos armazenados (Stored Procedures).

## 🎯 Objetivo

Desenvolver um sistema de gerenciamento de biblioteca, permitindo o cadastro de livros, autores e usuários, além do controle de empréstimos, devoluções, disponibilidade de exemplares e atrasos.

## 🛠️ Tecnologias utilizadas

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- T-SQL
- Git e GitHub

## 📂 Estrutura do projeto

- **01 - DDL:** criação do banco de dados, tabelas, chaves primárias, chaves estrangeiras e constraints.
- **02 - Procedures:** implementação dos procedimentos armazenados e regras de negócio.
- **03 - DML:** inserção de dados, consultas e testes das funcionalidades.

## 🗃️ Modelagem do banco de dados

O banco de dados possui cinco tabelas:

- Livro
- Autor
- Usuario
- Escreve
- Emprestimo

O relacionamento entre autores e livros é do tipo muitos para muitos (N:N), utilizando uma tabela associativa com chave primária composta.

## ⚙️ Stored Procedures

| Procedure | Funcionalidade |
|---|---|
| CadastrarAutor | Cadastra autores |
| CadastrarLivro | Cadastra livros |
| CadastrarUsuario | Cadastra usuários |
| CadastrarEscreve | Relaciona autores e livros |
| RealizarEmprestimo | Registra empréstimos e diminui o estoque |
| DevolverLivro | Registra devoluções e repõe o estoque |
| AtualizarAtrasos | Atualiza o status dos empréstimos vencidos |

## 📋 Regras de negócio

- Cada usuário pode possuir apenas um empréstimo em aberto.
- O prazo de devolução é de sete dias.
- O empréstimo depende da disponibilidade do livro.
- A devolução aumenta a quantidade de exemplares disponíveis.
- Os empréstimos possuem três status: Ativo, Atrasado e Devolvido.
- A verificação de atrasos é executada antes da realização de novos empréstimos.

## 📖 Conhecimentos aplicados

- Modelagem de banco de dados relacional
- DDL e DML
- Primary Key e Foreign Key
- Chaves compostas
- Constraints, DEFAULT e IDENTITY
- Stored Procedures
- Estruturas condicionais com IF EXISTS
- Manipulação de datas com GETDATE e DATEADD
- Execução de procedures com EXEC
- Separação de lotes com GO

## 🚀 Como executar

1. Clonar o repositório.
2. Abrir os scripts no SQL Server Management Studio.
3. Executar os arquivos da pasta 01 - DDL.
4. Executar os arquivos da pasta 02 - Procedures.
5. Executar os scripts da pasta 03 - DML, selecionando o banco Rafa001_Biblioteca.

## 👨‍💻 Autor

**Rafael Willian**

Projeto desenvolvido para fins educacionais.
