--Procedure para cadastrar um Autor 
GO

CREATE PROCEDURE CadastrarAutor

	@nome varchar(100),
	@nacionalidade varchar (200)
	
AS
	BEGIN 
		insert into Autor (nomeCompleto, nacionalidade)
		values (@nome, @nacionalidade)
	END

GO
--Procedure para cadastrar os livros

CREATE PROCEDURE CadastrarLivro

	@isbn varchar(13),
	@tituloObra varchar (150),
	@editora varchar (100),
	@anoPublicacao int,
	@quantidadeDisponivel int
AS
	BEGIN 
		insert into Livro (isbn, titulo, editora, anoPublicacao, quantidadeDisponivel)
		values (@isbn, @tituloObra, @editora, @anoPublicacao, @quantidadeDisponivel)
	END

GO
--Procedure para cadastrar os livros

CREATE PROCEDURE CadastrarUsuario
	
	@nomeCompleto varchar (100),
	@email varchar (200),
	@telefone varchar (11)
AS
	BEGIN 
		insert into Usuario(nome_completo, email, telefone, dataCadastro)
		values (@nomeCompleto, @email, @telefone, GETDATE()) --funcao nativa dentro sgbd 
															 --pega a data e hora atuais e grava só a data na nossa coluna
	END

--Procedure para relacionar Autor e Livro 
Create Procedure CadastrarEscreve

	@isbn varchar (13),
	@codigoAutor int
As
	begin
		insert into Escreve(isbn, codigo_autor)
		values (@isbn, @codigoAutor)
	End

GO
--Realizar Emprestimo Livro para usuário
Create or Alter Procedure RealizarEmprestimo
	
	@isbn VARCHAR(13),
	@idUsuario INT
As
	begin

		exec AtualizarAtrasos;

		if exists (Select e.idUsuario, e.statusEmprestimo
		from Emprestimo e
		where e.idUsuario = @idUsuario and e.statusEmprestimo IN ('Ativo', 'Atrasado'))
		begin
			Print 'Voce já tem um livro emprestado, devolva primeiro malandro';
			Return
		End

		if exists (Select l.isbn, l.quantidadeDisponivel
		from Livro l
		where l.isbn = @isbn and l.quantidadeDisponivel <= 0)
		begin
			Print 'Não há livros desse exemplar disponíveis';
			Return
		End
		
		update Livro 
		set quantidadeDisponivel = quantidadeDisponivel - 1 
		where isbn = @isbn;

		insert into Emprestimo(isbn, idUsuario, dataEmprestimo, dataPrevista)
	values (@isbn, @idUsuario, GETDATE(), DateADD(DAY, 7, GETDATE()));
End

GO

--Devolver Livro
Create or Alter Procedure DevolverLivro
	
	@isbn VARCHAR(13),
	@idUsuario INT
	
As
	begin
		
		if exists (Select e.idUsuario, e.statusEmprestimo
		from Emprestimo e
		where e.isbn = @isbn and 
				e.idUsuario = @idUsuario and 
				e.statusEmprestimo in('Ativo', 'Atrasado'))
		begin
			update Livro 
			set quantidadeDisponivel = quantidadeDisponivel + 1 
			where isbn = @isbn;

			update Emprestimo 
			set statusEmprestimo = 'Devolvido',
				dataRealDevolucao = GETDATE()
			where isbn = @isbn and 
				  idUsuario = @idUsuario and
                  statusEmprestimo IN ('Ativo', 'Atrasado');

			 PRINT 'Livro devolvido!! Até a próxima';

		End
	End;

--Atualizar os Livros Atrasados
GO

Create or Alter Procedure AtualizarAtrasos
	as
	begin
		update Emprestimo
		set statusEmprestimo = 'Atrasado' 
		where  dataPrevista < GETDATE() and statusEmprestimo = 'Ativo';
	End
