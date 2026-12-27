use ecommerce;

delimiter //
Create procedure sp_produto_crud(
	in p_acao int,
    in p_idProduto int,
    in p_descricao varchar(200),
    in p_categoria enum(
		'Eletrônicos',
        'Vestuário',
        'Brinquedo',
        'Alimentos',
        'Móveis',
        'Informática',
        'Acessorios',
        'Armazenamento',
        'Cabos',
        'Ergonomia'
    ),
    in p_valor decimal(10,2)
)
Begin
	if p_acao = 1 then
		insert into Produto(idProduto, descricao, Categoria, valor)
        values (p_idProduto, p_descricao, p_categoria, p_valor);
	elseif  p_acao = 2 then
		update Produto
        set valor = p_valor
        where idProduto = p_idProduto;
	elseif p_acao = 3 then
		delete from Produto
        where idProduto = p_idProduto;
	end if;
end //
delimiter ;

-- --------------------------------------------------------
-- Inserir
call sp_produto_crud (1,900,'Produto Teste','Armazenamento', 50.00);
select * from Produto where idProduto = 900;

select * from Produto;

-- ----------------------------------------------------------------
-- Alterar
call sp_produto_crud(2,900,null,null, 75.00);
select * from Produto where  idProduto = 900;


-- -------------------------------------------
-- Apagar

call sp_produto_crud(3, 900, null,null,null);
select * from Produto where idProduto = 900;
