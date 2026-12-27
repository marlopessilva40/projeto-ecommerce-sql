use ecommerce;


-- criando regras de acesso  ------------------------

-- 1 gerente ------------------------------
create user if not exists 'gerente_ecommerce'@'localhost' identified by '123456@123';
grant select on ecommerce.vw_clientes_localidades to 'gerente_ecommerce'@'localhost';
grant select on ecommerce.vw_parceiros_responsaveis to 'gerente_ecommerce'@'localhost';
grant select on ecommerce. vw_produtos_mais_vendidos to 'gerente_ecommerce'@'localhost';
grant select on ecommerce.vw_clientes_perfil_recorrencia to 'gerente_ecommerce'@'localhost';
grant select on ecommerce.vw_pedido_produtos_estoque to 'gerente_ecommerce'@'localhost';

-- 2 Operador -----------------------------------------------------------------
create user if not exists 'operador_ecommerce'@'localhost' identified by '123456@123';
grant select on ecommerce.vw_produtos_mais_vendidos to 'operador_ecommerce'@'localhost';

flush privileges;

show grants for 'operador_ecommerce'@'localhost';
show grants for 'gerente_ecommerce'@'localhost';




show grants for 'gerente_ecommerce'@'localhost';
show grants for 'operador_ecommerce'@'localhost';