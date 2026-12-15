CREATE DATABASE IF NOT EXISTS ecommerce
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_0900_ai_ci;
  
  use ecommerce;
  
  -- 1. Endereco
CREATE TABLE Endereco (
  idEndereco INT NOT NULL AUTO_INCREMENT,
  logradouro VARCHAR(200) NOT NULL,
  numero CHAR(4) NOT NULL,
  bairro VARCHAR(45) NOT NULL,
  cidade VARCHAR(45) NOT NULL,
  uf CHAR(2) NOT NULL,
  cep VARCHAR(9) NOT NULL,
  PRIMARY KEY (idEndereco)
) ENGINE = InnoDB;

desc endereco;

-- 2. ClienteSuperClasse
CREATE TABLE ClienteSuperClasse (
  idCliente INT NOT NULL AUTO_INCREMENT,
  primeiroNome VARCHAR(45) NOT NULL,
  sobreNome VARCHAR(45) NOT NULL,
  idendereco INT NOT NULL,
  tipoCliente ENUM('PJ', 'PF') NOT NULL,
  PRIMARY KEY (idCliente),
   CONSTRAINT fk_cliente_endereco
		FOREIGN KEY (idendereco) REFERENCES Endereco (idEndereco)
   ) ENGINE = InnoDB;
   
   desc ClienteSuperClasse;
   
   -- 3. ClientePf 
CREATE TABLE ClientePf (
  idCliente INT NOT NULL,
  cpf CHAR(11) NOT NULL,
  PRIMARY KEY (idCliente),
  UNIQUE (cpf),
  CONSTRAINT fk_clientepf_cliente  
			FOREIGN KEY (idCliente) REFERENCES ClienteSuperClasse (idCliente)
) ENGINE = InnoDB;

desc clientepf;

-- 4. ClientePj 
CREATE TABLE ClientePj (
  idCliente INT NOT NULL,
  cnpj CHAR(14) NOT NULL,
  NomeFantasia VARCHAR(100) NOT NULL,
  PRIMARY KEY (idCliente),
  UNIQUE (cnpj),
  CONSTRAINT fk_clientepj_cliente
		FOREIGN KEY (idCliente)  REFERENCES ClienteSuperClasse (idCliente)
  ) ENGINE = InnoDB;
  
  desc clientepj;
  
  -- 5. Pedido
CREATE TABLE Pedido (
  idPedido INT NOT NULL AUTO_INCREMENT,
  statusPedido ENUM('Em andamento', 'Processando', 'Enviado', 'Entregue', 'Cancelado') NOT NULL DEFAULT 'Em andamento',
  descricao VARCHAR(100) NULL,
  frete DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  idCliente INT NOT NULL,
  PRIMARY KEY (idPedido),
  CONSTRAINT fk_pedido_cliente
		FOREIGN KEY (idCliente) REFERENCES ClienteSuperClasse (idCliente)
   ) ENGINE = InnoDB;
   
   desc pedido;
   
   -- 6. Pagamento
CREATE TABLE Pagamento (
  idPagamento INT NOT NULL AUTO_INCREMENT,
  tipoPagamento ENUM('Pix', 'Cartão de Crédito', 'Boleto', 'Débito') NOT NULL,
  detalhes VARCHAR(45) NULL,
  idCliente INT NOT NULL,
  PRIMARY KEY (idPagamento),
  CONSTRAINT fk_pagamento_cliente
		FOREIGN KEY (idCliente)  REFERENCES ClienteSuperClasse (idCliente)
 ) ENGINE = InnoDB;

desc pagamento;

-- 7. PedidoPagamento 
CREATE TABLE PedidoPagamento (
  idPagamento INT NOT NULL,
  idPedido INT NOT NULL,
  valor DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (idPagamento, idPedido),
    CONSTRAINT fk_pedidopagamento_pagamento
		FOREIGN KEY (idPagamento) REFERENCES Pagamento (idPagamento),
    CONSTRAINT fk_pedidopagamento_pedido
		FOREIGN KEY (idPedido) REFERENCES Pedido (idPedido)
) ENGINE = InnoDB;

desc pedidopagamento;


-- 8. Entrega
CREATE TABLE Entrega (
  idEntrega INT NOT NULL AUTO_INCREMENT,
  StatusEntrega ENUM('Aguardando envio', 'Em trânsito', 'Entregue', 'Devolvido', 'Extraviado') NOT NULL DEFAULT 'Aguardando envio',
  codigoRastreamento VARCHAR(45) NOT NULL,
  idPedido INT NOT NULL,
  dataEnvio DATETIME NULL,
  dataEntrega DATETIME NULL,
  PRIMARY KEY (idEntrega),
  CONSTRAINT fk_entrega_pedido
		FOREIGN KEY (idPedido) REFERENCES Pedido (idPedido)
  ) ENGINE = InnoDB;
  
  desc entrega;
  
  -- 9. Produto
CREATE TABLE Produto (
  idProduto INT NOT NULL AUTO_INCREMENT,
  descricao VARCHAR(200) NOT NULL,
  categoria ENUM('Eletrônico', 'Vestuário', 'Brinquedos', 'Alimentos', 'Móveis') NOT NULL,
  valor DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (idProduto)
) ENGINE = InnoDB;

desc produto;

-- 10. ProdutoPedido 
CREATE TABLE ProdutoPedido (
  idProduto INT NOT NULL,
  idPedido INT NOT NULL,
  quantidade INT NOT NULL DEFAULT 1,
  statusItem ENUM('Disponível', 'Sem estoque') NOT NULL DEFAULT 'Disponível',
  precoUnitario DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (idProduto, idPedido),
  CONSTRAINT fk_produtopedido_produto
		FOREIGN KEY (idProduto) REFERENCES Produto (idProduto),
  CONSTRAINT fk_produtopedido_pedido
		FOREIGN KEY (idPedido) REFERENCES Pedido (idPedido)
  ) ENGINE = InnoDB;
  
  desc produtopedido;
  
  -- 11. Estoque
CREATE TABLE Estoque (
  idEstoque INT NOT NULL AUTO_INCREMENT,
  local ENUM('CD São Paulo', 'CD Campinas', 'CD Itu', 'CD Rio de Janeiro') NOT NULL,
  PRIMARY KEY (idEstoque)
) ENGINE = InnoDB;

desc estoque;

-- 12. ProdutoEstoque (Associativa N:M entre Produto e Estoque)
CREATE TABLE ProdutoEstoque (
  idProduto INT NOT NULL,
  idEstoque INT NOT NULL,
  quantidade INT NOT NULL DEFAULT 0,
  PRIMARY KEY (idProduto, idEstoque),
  CONSTRAINT fk_produtoestoque_produto
		FOREIGN KEY (idProduto) REFERENCES Produto (idProduto),
  CONSTRAINT fk_produtoestoque_estoque
		FOREIGN KEY (idEstoque) REFERENCES Estoque (idEstoque)
   ) ENGINE = InnoDB;
   
   desc produtoestoque;
   
   -- 13. Fornecedor
CREATE TABLE Fornecedor (
  idfornecedor INT NOT NULL AUTO_INCREMENT,
  razaoSocial VARCHAR(100) NOT NULL,
  cnpj CHAR(14) NOT NULL,
  PRIMARY KEY (idfornecedor),
  UNIQUE (cnpj)
) ENGINE = InnoDB;

desc fornecedor;

-- 14. ProdutoFornecedor (Associativa N:M entre Fornecedor e Produto)
CREATE TABLE ProdutoFornecedor (
  idfornecedor INT NOT NULL,
  idProduto INT NOT NULL,
  quantidade INT NOT NULL DEFAULT 0,
  PRIMARY KEY (idfornecedor, idProduto),
  CONSTRAINT fk_produtofornecedor_fornecedor
		FOREIGN KEY (idfornecedor) REFERENCES Fornecedor (idfornecedor),
   CONSTRAINT fk_produtofornecedor_produto
		FOREIGN KEY (idProduto) REFERENCES Produto (idProduto)
   ) ENGINE = InnoDB;
   
   desc produtofornecedor;
   
   -- 15. TerceiroVendedor
CREATE TABLE TerceiroVendedor (
  idtVendedor INT NOT NULL AUTO_INCREMENT,
  razaoSocial VARCHAR(100) NOT NULL,
  local VARCHAR(100) NULL,
  nomeFantasia VARCHAR(100) NULL,
  PRIMARY KEY (idtVendedor)
) ENGINE = InnoDB;

desc  terceiroVendedor;


-- 16. TerceiroVendedorProduto 
CREATE TABLE IF NOT EXISTS TerceiroVendedorProduto (
  idtVendedor INT NOT NULL,
  idProduto INT NOT NULL,
  quantidade INT NOT NULL DEFAULT 1,
  PRIMARY KEY (idtVendedor, idProduto),
  CONSTRAINT fk_tvendedorproduto_vendedor
		FOREIGN KEY (idtVendedor) REFERENCES TerceiroVendedor (idtVendedor),
  CONSTRAINT fk_tvendedorproduto_produto
		FOREIGN KEY (idProduto) REFERENCES Produto (idProduto)
    ) ENGINE = InnoDB;
    
    desc terceirovendedorproduto;


