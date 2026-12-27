use ecommerce;

-- ============================================================================
-- 1. auditoria de exclusao de clientes
-- ============================================================================

create table if not exists clientehistoricoexclusao (
    idlog int auto_increment primary key,
    idcliente int not null,
    tipocliente varchar(10),
    nomecompleto varchar(200),
    dataexclusao datetime default current_timestamp
);

drop trigger if exists trg_cliente_before_delete;

delimiter //
create trigger trg_cliente_before_delete
before delete on clientesuperclasse
for each row
begin
    insert into clientehistoricoexclusao (
        idcliente,
        tipocliente,
        nomecompleto
    )
    values (
        old.idcliente,
        old.tipocliente,
        trim(concat(coalesce(old.primeironome, ''), ' ', coalesce(old.sobrenome, '')))
    );
end //
delimiter ;

-- ============================================================================
-- 2. historico de alteracao de preco de produtos
-- ============================================================================

create table if not exists historicoprecoproduto (
    idhistorico int auto_increment primary key,
    idproduto int not null,
    preco_anterior decimal(10,2) not null,
    preco_novo decimal(10,2) not null,
    alterado_em datetime default current_timestamp
);

drop trigger if exists trg_produto_valor_before_update;

delimiter //
create trigger trg_produto_valor_before_update
before update on produto
for each row
begin
    if new.valor < 0 then
        signal sqlstate '45000'
        set message_text = 'valor do produto nao pode ser negativo.';
    end if;

    if new.valor <> old.valor then
        insert into historicoprecoproduto (
            idproduto,
            preco_anterior,
            preco_novo
        )
        values (
            old.idproduto,
            old.valor,
            new.valor
        );
    end if;
end //
delimiter ;

-- ============================================================================
-- 3. validacao de produtopedido (insert)
-- ============================================================================

drop trigger if exists trg_produtopedido_before_insert;

delimiter //
create trigger trg_produtopedido_before_insert
before insert on produtopedido
for each row
begin
    declare v_valor_atual decimal(10,2);

    if new.quantidade <= 0 then
        signal sqlstate '45000'
        set message_text = 'quantidade do item deve ser maior que zero.';
    end if;

    if new.precounitario is null then
        select valor
        into v_valor_atual
        from produto
        where idproduto = new.idproduto;

        if v_valor_atual is null then
            signal sqlstate '45000'
            set message_text = 'produto sem valor cadastrado para preencher precounitario.';
        end if;

        set new.precounitario = v_valor_atual;
    end if;

    if new.precounitario is not null and new.precounitario < 0 then
        signal sqlstate '45000'
        set message_text = 'preco unitario invalido em produtopedido.';
    end if;
end //
delimiter ;