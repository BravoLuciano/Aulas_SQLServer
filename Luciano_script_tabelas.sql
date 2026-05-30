CREATE DATABASE estoque;

USE estoque;

CREATE TABLE categoria (
    id_categoria INT IDENTITY(1,1) PRIMARY KEY,
    categoria VARCHAR(50) NOT NULL
);

CREATE TABLE produto (
    id_produto INT IDENTITY(1,1) PRIMARY KEY,
    id_categoria INT NOT NULL,
    nome VARCHAR(100) NOT NULL,
    descricao VARCHAR(255),
    valor_custo DECIMAL(10,2) NOT NULL,
    valor_venda DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (id_categoria) REFERENCES categoria(id_categoria)
);

CREATE TABLE itens (
    id_itens INT IDENTITY(1,1) PRIMARY KEY,
    id_produto INT NOT NULL,
    FOREIGN KEY (id_produto) REFERENCES produto(id_produto)
);

CREATE TABLE movimentacao (
    id_movimentacao INT IDENTITY(1,1) PRIMARY KEY,
    id_itens INT NOT NULL,
    tipo VARCHAR(1) NOT NULL,
    data_movimentacao DATE NOT NULL,
    motivo VARCHAR(100),
    quantidade INT NOT NULL,
    FOREIGN KEY (id_itens) REFERENCES itens(id_itens)
);

CREATE TABLE estoque (
    id_estoque INT IDENTITY(1,1) PRIMARY KEY,
    id_produto INT NOT NULL,
    saldo INT NOT NULL DEFAULT 0,
    data_movimentacao DATE,
    FOREIGN KEY (id_produto) REFERENCES produto(id_produto)
);
