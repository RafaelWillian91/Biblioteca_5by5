--Cadastrar Livro
exec CadastrarLivro @isbn ='9788535914849' , 
     @tituloObra = 'O grande ano', 
     @editora = 'Companhia das Letras', 
     @anoPublicacao = 2009, 
     @quantidadeDisponivel = 4;


EXEC CadastrarLivro
    @isbn = '9780000000001',
    @tituloObra = 'Dom Casmurro',
    @editora = 'Editora Abril',
    @anoPublicacao = 1899,
    @quantidadeDisponivel = 5;

EXEC CadastrarLivro
    @isbn = '9780000000002',
    @tituloObra = 'O Alienista',
    @editora = 'Editora Ática',
    @anoPublicacao = 1882,
    @quantidadeDisponivel = 3;

EXEC CadastrarLivro
    @isbn = '9780000000003',
    @tituloObra = 'Memórias Póstumas de Brás Cubas',
    @editora = 'Companhia das Letras',
    @anoPublicacao = 1881,
    @quantidadeDisponivel = 7;

EXEC CadastrarLivro
    @isbn = '9780000000004',
    @tituloObra = 'Iracema',
    @editora = 'Editora Moderna',
    @anoPublicacao = 1865,
    @quantidadeDisponivel = 2;

EXEC CadastrarLivro
    @isbn = '9780000000005',
    @tituloObra = 'O Guarani',
    @editora = 'Editora Ática',
    @anoPublicacao = 1857,
    @quantidadeDisponivel = 4;


-----------------------------------------------------

-- Cadasterar Autor
EXEC CadastrarAutor
    @nome = 'Machado de Assis',
    @nacionalidade = 'Brasileiro';

EXEC CadastrarAutor
    @nome = 'Clarice Lispector',
    @nacionalidade = 'Brasileira';

EXEC CadastrarAutor
    @nome = 'Jorge Amado',
    @nacionalidade = 'Brasileiro';

EXEC CadastrarAutor
    @nome = 'J. K. Rowling',
    @nacionalidade = 'Britânica';

EXEC CadastrarAutor
    @nome = 'Stephen King',
    @nacionalidade = 'Americano';

EXEC CadastrarAutor
    @nome = 'George Orwell',
    @nacionalidade = 'Britânico';

EXEC CadastrarAutor
    @nome = 'Robert C. Martin',
    @nacionalidade = 'Americano';

EXEC CadastrarAutor
    @nome = 'Joshua Bloch',
    @nacionalidade = 'Americano';


--------------------------------------------------------

--Cadastrar Usuario
EXEC CadastrarUsuario 
    @nomeCompleto = 'Edson de Barros',
    @email = 'edson@example.com',
    @telefone = '16000000001';

EXEC CadastrarUsuario 
    @nomeCompleto = 'Jose Sem Pressa',
    @email = 'jose@example.com',
    @telefone = '16000000004';

EXEC CadastrarUsuario 
    @nomeCompleto = 'Bruno Boa Praca',
    @email = 'bruno@example.com',
    @telefone = '16000000006';

EXEC CadastrarUsuario 
    @nomeCompleto = 'Dolores de Cabeça',
    @email = 'dolores@example.com',
    @telefone = '16000000003';

EXEC CadastrarUsuario
    @nomeCompleto = 'Carlos Boa Sorte',
    @email = 'carlos@example.com',
    @telefone = '16000000007';

EXEC CadastrarUsuario
    @nomeCompleto = 'Maria Sem Sono',
    @email = 'maria@example.com',
    @telefone = '16000000008';


-------------------------------------------------

--Relacionar Autor e Livro N-N - chave composta

exec CadastrarEscreve @isbn = '9780000000001', @codigoAutor = 1;
exec CadastrarEscreve @isbn = '9780000000001', @codigoAutor = 2;
exec CadastrarEscreve @isbn = '9780000000003', @codigoAutor = 3;
exec CadastrarEscreve @isbn = '9788535914849', @codigoAutor = 3;
EXEC CadastrarEscreve @isbn = '9780000000001', @codigoAutor = 3;
EXEC CadastrarEscreve @isbn = '9780000000003', @codigoAutor = 1;
EXEC CadastrarEscreve @isbn = '9780000000003', @codigoAutor = 2;
EXEC CadastrarEscreve @isbn = '9788535914849', @codigoAutor = 1;
EXEC CadastrarEscreve @isbn = '9788535914849', @codigoAutor = 2;
EXEC CadastrarEscreve @isbn = '9780000000001', @codigoAutor = 4;
EXEC CadastrarEscreve @isbn = '9780000000003', @codigoAutor = 5;
EXEC CadastrarEscreve @isbn = '9788535914849', @codigoAutor = 6;
EXEC CadastrarEscreve @isbn = '9780000000003', @codigoAutor = 7;
EXEC CadastrarEscreve @isbn = '9788535914849', @codigoAutor = 4;
EXEC CadastrarEscreve @isbn = '9780000000001', @codigoAutor = 6;

----------------------------------------------------------------
--Realizar emprestimo de Livro
exec RealizarEmprestimo @isbn = '9780000000001', @idUsuario = 1;
exec RealizarEmprestimo @isbn = '9780000000001', @idUsuario = 2;
exec RealizarEmprestimo @isbn = '9780000000001', @idUsuario = 3;
exec RealizarEmprestimo @isbn = '9780000000001', @idUsuario = 4;
exec RealizarEmprestimo @isbn = '9780000000001', @idUsuario = 5;
exec RealizarEmprestimo @isbn = '9780000000001', @idUsuario = 6;

-------------------------------------------------------------------
--Devolver Livro

exec DevolverLivro @isbn = '9780000000001', @idUsuario = 1;
exec DevolverLivro @isbn = '9780000000001', @idUsuario = 2;

-------------------------------------------------------------------------
--Atualizar Atrasos

exec AtualizarAtrasos