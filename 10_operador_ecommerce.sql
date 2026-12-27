use ecommerce;

-- tem acesso
select * from vw_produtos_mais_vendidos limit 5;

-- acesso negado
select * from vw_clientes_localidades limit 4;
select * from produto limit 5;
select * from produtopedido limit 5;

insert into produtopedido(idproduto,idpedido,quantidade,statusitem,precounitario)
values (1,1,1,'disponivel',null)

