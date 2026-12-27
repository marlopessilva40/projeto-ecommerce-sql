use ecommerce;


-- Busca rapida de pedidos por cliente
Create index idx_pedido_cliente on Pedido (idcliente);
show index from Pedido;
explain select idPedido, statusPedido, frete
from pedido
where idcliente = 1;

-- Exemplo HASH
Create index idx_produto_categoria_hash on Produto(categoria) using hash;
show index from Produto;


-- modelo Hash
Create temporary table lab_codigo_hash(
	id int not null,
    codigo varchar(20) not null,
    index idx_codigo_hash(codigo) using hash
) engine = memory;

show index from lab_codigo_hash;

-- Qual departamento com maior numero de pessoas?

select categoria, count(*) as total_produtos
from produto
group by categoria
order by total_produtos desc
limit 1;


-- Quais sao os departamentos por cidade?
select cidade, uf, count(*) as total_enderecos
from endereco
group by cidade, uf
order by cidade;

-- Relaçao de empregados por departamento
select tipoCliente, idCliente, primeiroNome, Sobrenome
from clientesuperclasse
order by tipoCliente, primeiroNome;

-- ----------------------------------------------------------------
-- Indice
-- Busca rapida de produtos por categoria
Create index Idx_produto_categoria on Produto(categoria);
show index from produto;
explain select idProduto, descricao, valor
from produto
where categoria = 'Informática';

-- ----------------------------------------------------------------------
Create index idx_endereco_cidade_uf on Endereco(cidade,uf);
show index from endereco;

-- ----------------------------------------------------------------------
Create index idx_cliente_tipo_nome on Clientesuperclasse(tipoCliente,primeiroNome);
show index from clientesuperclasse



