CREATE DATABASE Rafa001_Biblioteca;

USE Rafa001_Biblioteca;

CREATE TABLE Livro
(
    isbn VARCHAR(13) NOT NULL,
    titulo VARCHAR(150) NOT NULL,
    editora VARCHAR(100),
    anoPublicacao INT,
    quantidadeDisponivel INT NOT NULL,

    CONSTRAINT pk_livro PRIMARY KEY (isbn),
    CONSTRAINT ck_livro_quantidade CHECK(quantidadeDisponivel >= 0)
);

CREATE TABLE Usuario
(
    id_usuario INT IDENTITY(1,1) NOT NULL,
    nome_completo VARCHAR(100) NOT NULL,
    email VARCHAR(200) NOT NULL,
    telefone VARCHAR(11),
    dataCadastro DATE NOT NULL,

    CONSTRAINT pk_usuario PRIMARY KEY (id_usuario)
);

CREATE TABLE AUTOR
(
    codigo INT IDENTITY(1,1) NOT NULL,
    nomeCompleto VARCHAR(100) NOT NULL,
    nacionalidade VARCHAR(200) NOT NULL,

    CONSTRAINT pk_autor PRIMARY KEY (codigo)
);



CREATE TABLE Escreve
(
    isbn VARCHAR(13) NOT NULL,
    codigo_autor INT NOT NULL,

    CONSTRAINT pk_escreve
        PRIMARY KEY (isbn, codigo_autor),

    CONSTRAINT fk_escreve_livro
        FOREIGN KEY (isbn)
        REFERENCES Livro(isbn),

    CONSTRAINT fk_escreve_autor
        FOREIGN KEY (codigo_autor)
        REFERENCES Autor(codigo)
);

CREATE TABLE Emprestimo
(
    codigo_emprestimo INT IDENTITY(1,1) NOT NULL,
    isbn VARCHAR(13) NOT NULL,
    idUsuario INT NOT NULL,

    dataEmprestimo DATE NOT NULL ,
    dataPrevista DATE NOT NULL,
    dataRealdevolucao DATE,

    statusEmprestimo VARCHAR(20) NOT NULL DEFAULT 'Ativo',

    CONSTRAINT pk_emprestimo PRIMARY KEY(codigo_emprestimo),

    CONSTRAINT fk_emprestimo_livro
        FOREIGN KEY (isbn)
        REFERENCES Livro(isbn),

    CONSTRAINT fk_emprestimo_usuario
        FOREIGN KEY (idUsuario)
        REFERENCES Usuario(id_usuario),

      CONSTRAINT ck_emprestimo_status
        CHECK (statusEmprestimo IN('Ativo', 'Devolvido','Atrasado'))
);