use ecommerce;

-- 1 Recuperaçao Simples com ordenaçao OrderBy
-- Quais são os produtos cadastrato, ordenados de maior para o menor valor

desc produto;
Select
	idproduto,descricao, categoria, valor
from Produto
order by valor Desc;

-- 2 Quais pedidos não estao cancelados, ordenados do mais recente para o mais antigo?
desc pedido;
select 
	idpedido, datapedido,statuspedido, frete, idcliente
from pedido
where statusPedido <> "Cancelado"
order by dataPedido desc;

-- 3 Quais itens de pedido estão disponiveis e qual o valor total de cada item?
desc produtopedido;
desc produto;
select 
	pd.idpedido, p.idproduto,pd.quantidade, pd.precoUnitario, pd.statusItem, p.descricao,
round(pd.quantidade * pd.precoUnitario,2) as subtotal_item
from produtopedido as pd , produto as p
where pd.idproduto = p.idproduto and pd.statusItem = "Disponível"
order by subtotal_item desc, p.descricao;

-- 4 Quais pedidos tem itens disponiveis com subtotal de itens acima de R$100,00, e qual e esse valor total?
desc produtopedido;
desc produto;
select 
	pp.idpedido,
    count(pp.idproduto) as qtd_itens_disponiveis,
    round(sum(pp.quantidade * pp.precoUnitario), 2) as total_itens_pedido
from produtopedido as pp
inner join produto as p
	on pp.idproduto = p.idproduto
where pp.statusItem = "Disponível"
group by pp.idpedido
having sum(pp.quantidade * pp.precoUnitario)>  100.00
order by total_itens_pedido desc;

-- 5 Quantos pedidos forma feitos por cada cliente?
select * from clienteSuperClasse;
select * from pedido;
select
	c.idCliente,
    concat(c.primeiroNome, ' ', c.sobreNome) as nome_Cliente,
    c.tipoCliente,
    count(p.idpedido) as total_pedidos,
    round(coalesce(sum(p.frete),0),2) as total_frete
from clienteSuperClasse as c
left join pedido as p
	on c.idcliente = p.idcliente
group by
	c.idcliente,
    c.primeiroNome,
    c.sobreNome,
    c.tipoCliente
 having count(p.idpedido)>= 1 --
order by total_pedidos desc, nome_cliente asc;

-- 6 Relação de nomes dos fornecedores e nomes dos produtos
select * from fornecedor as f;
select * from produtofornecedor as pf;
select * from produto as p;

select 
	f.idfornecedor, f.razaoSocial as fornecedor, f.cnpj,
    p.idproduto,  p.descricao as produto, p.categoria, p.valor,
    pf.quantidade as qtd_fornecida
from fornecedor as f
inner join produtofornecedor as pf
	on f.idfornecedor = pf.idfornecedor
inner join produto as p
	on pf.idproduto = p.idproduto
order by f.razaoSocial asc;

-- 7 relação de produtos, fornecedores e estoques
select * from produto;
select * from produtoFornecedor;
select * from produtoestoque;
select * from estoque;

select 
	p.idproduto,
    p.descricao as produto,
    p.categoria,
    p.valor,
    f.razaoSocial as fornecedor,
    pf.quantidade as qtd_fornecida,
    e.local as local_estoque,
    pe.quantidade as qtd_em_estoque,
    e.capacidade as capacidade_estoque
from produto as p
inner join produtoFornecedor as pf
	on p.idProduto =pf.idProduto
inner join fornecedor as f
	on pf.idFornecedor = f.idFornecedor
inner join produtoEstoque as pe
	on p.idProduto = pe.idProduto
inner join estoque as e
	on e.idEstoque = pe.idEstoque
order by p.descricao asc, f.razaoSocial asc;

-- 8 algum vendedor (terceiro) tambem e fornecedor:
select
	tv.idTerceiroVendedor,
    f.idfornecedor,
    tv.razaoSocial,
    tv.nomeFantasia,
    f.cnpj,
    tv.local as local_vendedor,
    tv.contato as contato_vendedor,
    f.contato as contato_fornecedor
from terceiroVendedor as tv
inner join fornecedor as f
	on trim(lower(tv.razaoSocial)) = trim(lower(f.razaoSocial))
order by tv.razaoSocial asc;

-- 9 Acompanhamento logistico e tempo em dias por pedido
select
	p.idPedido,
    concat(c.primeiroNome, ' ', c.sobreNome) as Cliente,
    p.statusPedido,
    e.statusEntrega,
    e.codigoRastreamento,
    p.dataPedido,
    e.dataEnvio, 
    e.dataEntrega,
case
	when e.dataEntrega is not null and e.dataEnvio is not null
		then datediff(e.dataEntrega, e.dataEnvio)
	when e. dataEntrega is not null
		then datediff(e.dataEntrega, p.dataPedido)
	else datediff(curdate(), p.dataPedido)
end as dias_decorridos
from pedido as p
inner join clienteSuperClasse as c
	on p.idCliente = c.idCliente
left join entrega as e
	on p.idpedido = e.idpedido
where p.statusPedido <> "Cancelado"
order by p.dataPedido desc, p.idPedido desc;

-- 9 Acompanhamento Logistico e tempo em dias por pedido
select
	p.idPedido,
    concant(c.primeiroNome,' ',c.sobreNome) as cliente,
    p.statusPedido,
    e.statusEntrega,
    e.codigoRastreamento,
    p.dataPedido,
    e.dataEnvio,
    e.dataEntrega,
case
	when e.dataEntrega is not null and e.dataEnvio is not null
		then datediff(e.dateEntrega, e.dataEnvio)
	when e.dataEntrega is not null
		then datediff(e.dataEntrega, p.dataEnvio)
	else datediff(Curdate(), p.dataPedido)
end as dias_decorridos
from pedido as p
inner join clienteSuperClasse as c
	on p.idCliente = c.idCliente
Left join entrega as e
	on p.idPedido = e.idPedido
where p.statusPedido <> "Cancelado"
order by p.dataPedido desc;
    
    -- 10 total pago por pedido e tipo de pagamento
select 
	pp.idPedido,
    pg.tipoPagamento,
    count(*) as qtd_lancamentos,
    round(sum(pp.valor),2) as total_valor
from pedidopagamento as pp
inner join pagamento as pg
	on pp.idPagamento = pg.idPagamento
group by
	pp.idPedido,
    pg.tipoPagamento
order by pp.idPedido asc;

    