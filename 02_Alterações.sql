use ecommerce;

-- 1. Endereco: permitir números maiores e "S/N"
alter table endereco
	modify column numero varchar(10) not null;
    
-- 2. Pedido: adicionar data de criação do pedido
alter table pedido
	add column dataPedido datetime not null default current_timestamp after idPedido;
desc pedido;

-- 3. Padronização de colunas
alter table ClienteSuperClasse
	change column idendereco idEndereco int not null;
desc clienteSuperClasse;

alter table clientepj
	change column	NomeFantasia nomeFantasia varchar(100) not null;
desc clientepj;

alter table entrega
	change column statusEntrega  statusEntrega enum("Aguardando envio","Em trânsito");
desc entrega;

-- 4. Correção do nome da PK/FK de TerceiroVendedor (se quiser padronizar)
show create table TerceiroVendedorProduto;

alter table TerceiroVendedorProduto
	drop foreign key fk_tvendedorproduto_vendedor,
    drop foreign key fk_tvendedorproduto_produto;
    
-- renomear a pk na tabela pai
alter table TerceiroVendedor
	change column idtVendedor idTerceiroVendedor int not null auto_increment;
    
-- renomear a coluna na tabela filha e recriar as fks com cascata
alter table TerceiroVendedorProduto
	change column idtVendedor idTerceiroVendedor int not null,
	add constraint fk_tvendedorproduto_vendedor
		foreign key (idTerceiroVendedor) references TerceiroVendedor (idTerceiroVendedor)
        on update cascade on delete cascade,
	add constraint fk_tvendedorproduto_produto
		foreign key (idProduto) references Produto(idProduto)
        on update cascade on delete cascade;
        
-- 5. Regras de cascata nas demais tabelas
show create table clienteSuperClasse;
alter table clienteSuperClasse
	drop foreign key fk_cliente_endereco;

alter table clienteSuperClasse
        add constraint fk_clientesuperClasse_endereco
		foreign key(idEndereco) references	Endereco(idEndereco)
        on update cascade on delete restrict;
        
-- table clientePf
	alter table ClientePf
		drop foreign key fk_clientepf_cliente;
	alter table ClientePf
		add constraint fk_clientepf_cliente_cascade
		foreign key (idCliente) references ClienteSuperClasse(idCliente)
        on update cascade on delete cascade;
        
-- table clientPJ
alter table ClientePj
	drop foreign key fk_clientepj_cliente;

alter table ClientePj
	add constraint fk_clientepj_cliente_cascade
     foreign key (idCliente) references ClienteSuperClasse (idCliente)
     on update cascade on delete cascade;
     
-- table pedido
alter table pedido
	drop foreign key fk_pedido_cliente;

alter table pedido
	add constraint fk_pedido_cliente_restrict
		foreign key (idCliente) references ClienteSuperClasse (idCliente)
        on update cascade on delete restrict;
        
-- table pagamento
alter table pagamento
	drop foreign key fk_pagamento_cliente;
    
alter table pagamento
	add constraint fk_pagamento_cliente_cascade
	foreign key (idCliente) references ClienteSuperClasse (idCliente)
    on update cascade on delete cascade;
    
-- table pedido pagamento
alter table PedidoPagamento
	drop foreign key fk_pedidopagamento_pagamento,
    drop foreign key fk_pedidopagamento_pedido;
    
alter table PedidoPagamento
	add constraint fk_pedidopagamento_pagamento_cascade
		foreign key (idPagamento) references Pagamento(idPagamento)
		on update cascade on delete cascade,
	add constraint fk_pedidopagamento_pedido_cascade
		foreign key (idPedido) references Pedido(idpedido)
        on update cascade on delete cascade;

-- table Entrega
alter table Entrega
	drop foreign key fk_entrega_pedido;

alter table Entrega
	add constraint fk_entrega_pedido_cascade
		foreign key (idPedido) references Pedido (idPedido)
        on update cascade on delete cascade;
        
-- table Produto Pedido
alter table ProdutoPedido
	drop foreign key fk_produtopedido_produto,
    drop foreign key fk_produtopedido_pedido;
    
alter table ProdutoPedido
	add constraint fk_produtopedido_produto_cascade
		foreign key (idProduto) references Produto (idProduto)
        on update cascade on delete cascade,
	add constraint fk_produtopedido_pedido_cascade
		foreign key (idPedido) references Pedido (idPedido)
		on update cascade on delete cascade;
        
	--- table ProdutoEstoque
alter table ProdutoEstoque
	drop foreign key fk_produtoestoque_produto,
	drop foreign key fk_produtoestoque_estoque;
alter table ProdutoEstoque
	add constraint fk_produtoestoque_produto_cascade
		foreign key (idProduto) references Produto (idProduto)
		on update cascade on delete cascade,
	add constraint fk_produtoestoque_estoque_cascade
		foreign key (idEstoque) references Estoque (idEstoque)
		on update cascade on delete cascade;
        
-- table Produto Fornecedor
alter table ProdutoFornecedor
	drop foreign key fk_produtofornecedor_fornecedor,
    drop foreign key fk_produtofornecedor_produto;
    
alter table ProdutoFornecedor
	add constraint fk_produtofornecedor_fornecedor_cascade
		foreign key (idFornecedor) references Fornecedor(idFornecedor)
        on update cascade on delete cascade,
	add constraint fk_produtofornecedor_produto_cascade
		foreign key (idProduto) references Produto(idProduto)
        on update cascade on delete cascade;

desc entrega;
desc Endereco;
        

    
    
