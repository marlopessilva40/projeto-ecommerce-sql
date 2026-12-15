use ecommerce;

-- 1. ENDERECO 
alter table endereco
	add column complemento varchar(50) null after numero;
    
INSERT INTO Endereco (logradouro, numero, complemento, bairro, cidade, uf, cep) VALUES
('Rua das Flores', '120', 'Apto 12', 'Centro', 'Itu', 'SP', '13300-010'),
('Avenida Prudente de Moraes', 'S/N', NULL, 'Vila Nova', 'Itu', 'SP', '13301-100'),
('Rua Maestro José Vitório', '455', 'Casa 2', 'Centro', 'Itu', 'SP', '13300-050'),
('Avenida Washington Luís', '1020', 'Bloco B', 'Jardim Paraíso', 'Sorocaba', 'SP', '18050-000'),
('Rua Quinze de Novembro', '89', NULL, 'Centro', 'Salto', 'SP', '13320-020'),
('Alameda dos Ipês', '310', 'Fundos', 'Cidade Nova', 'Itu', 'SP', '13308-200'),
('Rua Santa Rita', 'S/N', 'Galpão 1', 'Distrito Industrial', 'Itu', 'SP', '13309-400'),
('Avenida General Carneiro', '740', 'Loja 3', 'Vila Lucy', 'Sorocaba', 'SP', '18040-000'),
('Rua Campos Sales', '215', NULL, 'Brasil', 'Indaiatuba', 'SP', '13330-000'),
('Rua Floriano Peixoto', '1500', 'Apto 44', 'Centro', 'Itu', 'SP', '13300-080');

desc endereco;
show columns from endereco;
select * from endereco;

-- 2. CLIENTESUPERCLASSE 
show columns from clientesuperclasse;

INSERT INTO ClienteSuperClasse (primeiroNome, sobrenome, idEndereco, tipoCliente) VALUES
('Ana Paula', 'Souza', 1, 'PF'),
('Carlos Eduardo', 'Lima', 2, 'PF'),
('Fernanda', 'Oliveira', 3, 'PF'),
('Lucas Gabriel', 'Santos', 4, 'PF'),
('Mariana', 'Costa', 5, 'PF'),
('Rafael Henrique', 'Alves', 6, 'PF'),
('TechSul', 'Comércio Ltda', 7, 'PJ'),
('Mercado Bom Preço', 'ME', 8, 'PJ'),
('Escritório Modelo', 'Serviços', 9, 'PJ'),
('Oficina Central', 'Peças', 10, 'PJ');

Select * from ClienteSuperClasse;


-- 3. CLIENTEPF 
show columns from clientepf;

-- 1. Adicionar dataNascimento na tabela ClientePf (DDL)
alter table  ClientePf
    add column dataNascimento date null after cpf;

INSERT INTO ClientePf (idCliente, cpf, dataNascimento) VALUES
(1, '12345678901', '1988-03-15'),
(2, '23456789012', '1992-07-22'),
(3, '34567890123', '1985-11-05'),
(4, '45678901234', '1995-01-30'),
(5, '56789012345', '1990-09-12'),
(6, '67890123456', '1979-06-25'),
(7, '78901234567', '1983-04-18'),
(8, '89012345678', '1998-12-02'),
(9, '90123456789', '1987-08-19'),
(10, '01234567890', '1991-05-10');

select * from clientepf;


-- 4. CLIENTEPJ 
show columns from clientepj;

-- Adicionar razaoSocial na tabela ClientePj (DDL)
alter table ClientePj
    add column razaoSocial varchar(100) not null after cnpj;

INSERT INTO ClientePj (idCliente, cnpj, razaoSocial, nomeFantasia) VALUES
(1, '20111000000101', 'Empresa 01 Ltda', 'Empresa 01'),
(2, '20111000000102', 'Empresa 02 Ltda', 'Empresa 02'),
(3, '20111000000103', 'Empresa 03 Ltda', 'Empresa 03'),
(4, '20111000000104', 'Empresa 04 Ltda', 'Empresa 04'),
(5, '20111000000105', 'Empresa 05 Ltda', 'Empresa 05'),
(6, '20111000000106', 'Empresa 06 Ltda', 'Empresa 06'),
(7, '20111000000107', 'TechSul Comércio Ltda', 'TechSul'),
(8, '20111000000108', 'Mercado Bom Preço ME', 'Bom Preço'),
(9, '20111000000109', 'Escritório Modelo Serviços', 'Modelo Serviços'),
(10, '20111000000110', 'Oficina Central Peças', 'Oficina Central');

select * from clientepj;

-- 5. PRODUTO 
show columns from produto;
ALTER TABLE Produto CHANGE COLUMN preco valor DECIMAL(10,2) NOT NULL;
ALTER TABLE Produto
    MODIFY COLUMN categoria ENUM(
        'Eletrônicos',
        'Vestuário',
        'Brinquedos',
        'Alimentos',
        'Móveis',
        'Informática',
        'Acessórios',
        'Armazenamento',
        'Cabos',
        'Ergonomia'
    ) NOT NULL;


-- 2. Inserir 10 produtos
INSERT INTO Produto (descricao,categoria,valor) VALUES
('Mouse Sem Fio - Mouse óptico 2.4GHz ergonômico', 'Informática', 59.90),
('Teclado Mecânico - Switch azul ABNT2 retroiluminado', 'Informática', 219.00),
('Monitor 24 Polegadas - Full HD IPS HDMI/DisplayPort', 'Informática', 789.00),
('Headset Gamer - Som estéreo com microfone ajustável', 'Acessórios', 149.90),
('SSD NVMe 500GB - Leitura até 3500MB/s M.2', 'Armazenamento', 269.00),
('Cabo HDMI 2.0 2m - Suporte 4K 60Hz blindado', 'Cabos', 29.90),
('Webcam Full HD - 1080p 30fps com foco automático', 'Informática', 159.00),
('Hub USB 4 Portas - USB 3.0 alta velocidade', 'Acessórios', 64.50),
('Suporte Notebook - Articulado em alumínio ventilado', 'Ergonomia', 89.90),
('Pendrive 64GB - USB 3.2 corpo metálico', 'Armazenamento', 44.90);
select * from produto;

-- ==========================================
-- ESTOQUE 
show columns from estoque;
ALTER TABLE Estoque
    MODIFY COLUMN local ENUM(
        'CD Itu - Setor A',
        'CD Itu - Setor B',
        'CD Sorocaba - Norte',
        'CD Sorocaba - Sul',
        'Filial Salto - Estoque 1',
        'Filial Indaiatuba - Central',
        'Galpão Eletrônicos 01',
        'Galpão Periféricos 02',
        'Depósito Retirada Rápida',
        'Hub Logístico Regional'
    ) NOT NULL,
    ADD COLUMN capacidade INT NOT NULL DEFAULT 0;


INSERT INTO Estoque (local, capacidade) VALUES
('CD Itu - Setor A', 1000),
('CD Itu - Setor B', 1500),
('CD Sorocaba - Norte', 2000),
('CD Sorocaba - Sul', 1200),
('Filial Salto - Estoque 1', 600),
('Filial Indaiatuba - Central', 800),
('Galpão Eletrônicos 01', 2500),
('Galpão Periféricos 02', 1800),
('Depósito Retirada Rápida', 500),
('Hub Logístico Regional', 3000);

select * from estoque;

-- ==========================================
-- 7. FORNECEDOR 
show columns from fornecedor;

alter table fornecedor
	add column contato varchar(20) not null after cnpj;

INSERT INTO Fornecedor (razaoSocial, cnpj, contato) VALUES
('Distribuidora Paulista Eletrônicos', '10111000000101', '1140010001'),
('Importadora ByteSul Ltda', '10111000000102', '1140010002'),
('Componentes Brasil S.A.', '10111000000103', '1540010003'),
('Conectividade Total ME', '10111000000104', '1940010004'),
('MegaStorage Suprimentos', '10111000000105', '1140010005'),
('Ergonômica & Cia Ltda', '10111000000106', '1140010006'),
('Áudio & Vídeo Master', '10111000000107', '1540010007'),
('Cabos & Redes Campinas', '10111000000108', '1940010008'),
('Inovação Hardware Ltda', '10111000000109', '1140010009'),
('Logística de Peças SP', '10111000000110', '1140010010');

select * from fornecedor;

-- ==========================================
-- 8. TERCEIROVENDEDOR 

show columns from terceirovendedor;
alter table TerceiroVendedor
	add column contato varchar(20) not null after nomeFantasia;

INSERT INTO TerceiroVendedor (razaoSocial, local, nomeFantasia, contato) VALUES
('João Silva Informática ME', 'Itu - SP', 'Loja do Técnico', '11980010001'),
('ClickTech Comércio Digital Ltda', 'Sorocaba - SP', 'ClickTech Store', '15980010002'),
('Mundo dos Cabos EIRELI', 'Salto - SP', 'Mundo dos Cabos', '11980010003'),
('Prime Hardware Distribuidora Ltda', 'Campinas - SP', 'Prime Hardware', '19980010004'),
('InfoRápido Serviços e Vendas', 'Indaiatuba - SP', 'InfoRápido', '19980010005'),
('Setup Gamer Comércio Ltda', 'São Paulo - SP', 'Setup Gamer BR', '11980010006'),
('SmartAcessórios Varejo ME', 'Itu - SP', 'SmartAcessórios', '11980010007'),
('TecnoFácil Soluções Ltda', 'Sorocaba - SP', 'TecnoFácil', '15980010008'),
('Casa do Upgrade Peças ME', 'Jundiaí - SP', 'Casa do Upgrade', '11980010009'),
('RedeConecta Varejo Digital', 'Itu - SP', 'RedeConecta', '11980010010');

select * from TerceiroVendedor;

-- ==========================================
-- 9. PAGAMENTO 

show columns from pagamento;

alter table pagamento
	modify column tipoPagamento Enum(
		"Boleto",
        "Cartão",
        "Dois cartões",
        "Pix",
        "Débito",
        "Crédito"
    ) not null;

INSERT INTO Pagamento (idCliente, tipoPagamento, detalhes) VALUES
(1, 'Cartão', 'Cartão de Crédito final 4512 - 2x sem juros'),
(2, 'Pix', 'Chave Pix CPF - pagamento instantâneo'),
(3, 'Boleto', 'Boleto bancário compensado - Banco do Brasil'),
(4, 'Cartão', 'Cartão de Débito final 8890 - à vista'),
(5, 'Pix', 'QR Code Pix - desconto aplicado'),
(6, 'Cartão', 'Cartão de Crédito final 3310 - 3x'),
(7, 'Boleto', 'Boleto registrado - vencimento 3 dias'),
(8, 'Pix', 'Transferência Pix - confirmação imediata'),
(9, 'Cartão', 'Cartão Corporativo final 9921 - à vista'),
(10, 'Cartão', 'Cartão de Crédito final 7744 - 5x sem juros');

select * from pagamento;

-- ==========================================
-- 10. PEDIDO 

show columns from pedido;

alter table Pedido
	modify column statusPedido enum(
    "Cancelado",
    "Confirmado",
    "Em Processamento",
    "Enviado",
    "Entregue"
) not null;

INSERT INTO Pedido (datapedido, statuspedido, descricao, frete, idcliente) VALUES
('2026-12-01', 'Confirmado', 'Compra via site - perifericos e acessorios', 19.90, 1),
('2026-12-02', 'Em processamento', 'Pedido com 2 itens de informatica', 24.50, 2),
('2026-12-03', 'Entregue', 'Monitor e cabo HDMI', 35.00, 3),
('2026-12-04', 'Confirmado', 'Armazenamento SSD e pendrive', 15.00, 4),
('2026-12-05', 'Cancelado', 'Pedido cancelado pelo cliente antes do envio', 18.00, 5),
('2026-12-06', 'Entregue', 'Suporte para notebook e hub USB', 22.00, 6),
('2026-12-07', 'Em processamento', 'Webcam e headset para home office', 19.90, 7),
('2026-12-08', 'Confirmado', 'Reposicao de acessorios e cabos', 14.90, 8),
('2026-12-09', 'Entregue', 'Kit de trabalho e armazenamento', 27.00, 9),
('2026-12-10', 'Confirmado', 'Pedido corporativo de perifericos', 29.90, 10);

select * from Pedido;

-- ==========================================
-- 11. PEDIDOPAGAMENTO 

show columns from pedidopagamento;

INSERT INTO PedidoPagamento (idpagamento, idpedido, valor) VALUES
(1, 1, 219.80),
(2, 2, 324.50),
(3, 3, 1235.00),
(4, 4, 315.00),
(5, 5, 118.00),
(6, 6, 422.00),
(7, 7, 269.90),
(8, 8, 164.90),
(9, 9, 827.00),
(10, 10, 529.90);

select * from pedidopagamento;

-- ==========================================
-- 12. ENTREGA 

show columns from entrega;

alter table Entrega
	modify column statusEntrega enum(
    'Aguardando postagem',
        'Em preparação',
        'Postado',
        'Em trânsito',
        'Saiu para entrega',
        'Entregue',
        'Tentativa de entrega',
        'Devolvido',
        'Cancelada'
    ) NOT NULL DEFAULT 'Em preparação';

INSERT INTO Entrega (statusentrega, codigorastreamento, idpedido, dataenvio, dataentrega) VALUES
('Aguardando postagem', 'BR1000000001IT', 1, NULL, NULL),
('Em trânsito', 'BR1000000002IT', 2, '2026-12-03', NULL),
('Entregue', 'BR1000000003IT', 3, '2026-12-03', '2026-12-05'),
('Em preparação', 'BR1000000004IT', 4, NULL, NULL),
('Cancelada', 'BR1000000005IT', 5, NULL, NULL),
('Entregue', 'BR1000000006IT', 6, '2026-12-06', '2026-12-08'),
('Saiu para entrega', 'BR1000000007IT', 7, '2026-12-08', NULL),
('Postado', 'BR1000000008IT', 8, '2026-12-09', NULL),
('Entregue', 'BR1000000009IT', 9, '2026-12-09', '2026-12-11'),
('Em preparação', 'BR1000000010IT', 10, NULL, NULL);

select * from Entrega;


-- ==========================================
-- 13. PRODUTOPEDIDO
show columns from produtopedido;

INSERT INTO ProdutoPedido (idproduto, idpedido, quantidade, statusItem, precoUnitario) VALUES
(1, 1, 2, 'Disponível', 89.90),
(2, 2, 1, 'Disponível', 249.00),
(3, 3, 1, 'Disponível', 799.00),
(4, 4, 1, 'Disponível', 279.90),
(5, 5, 2, 'Sem estoque', 34.90),
(6, 6, 1, 'Disponível', 69.90),
(7, 7, 1, 'Disponível', 59.90),
(8, 8, 3, 'Disponível', 159.00),
(9, 9, 2, 'Disponível', 189.90),
(10, 10, 4, 'Disponível', 74.90);

select * from produtopedido;

-- ==========================================
-- 14. PRODUTOESTOQUE 
show columns from produtoEstoque;

INSERT INTO ProdutoEstoque (idProduto, idEstoque, quantidade) VALUES
(1, 1, 45),
(2, 1, 30),
(3, 2, 18),
(4, 2, 50),
(5, 3, 120),
(6, 3, 25),
(7, 4, 40),
(8, 4, 22),
(9, 5, 35),
(10, 5, 60);

select * from produtoEstoque;

-- ==========================================
-- 15. PRODUTOFORNECEDOR 

show columns from produtofornecedor;

INSERT INTO ProdutoFornecedor (idProduto, idFornecedor, quantidade) VALUES
(1, 1, 100),
(2, 1, 80),
(3, 2, 50),
(4, 2, 120),
(5, 3, 200),
(6, 3, 90),
(7, 4, 110),
(8, 4, 75),
(9, 5, 95),
(10, 5, 150)
ON DUPLICATE KEY UPDATE
    quantidade = VALUES(quantidade);

select * from ProdutoFornecedor;

-- ==========================================
-- 16. TERCEIROVENDEDORPRODUTO 
show columns from terceirovendedorproduto;
show tables;
INSERT INTO TerceiroVendedorProduto (idTerceiroVendedor, idProduto, quantidade) VALUES
(1, 1, 25),
(1, 2, 15),
(2, 3, 10),
(2, 4, 30),
(3, 5, 60),
(3, 6, 20),
(4, 7, 35),
(4, 8, 18),
(5, 9, 22),
(5, 10, 40)
ON DUPLICATE KEY UPDATE
    quantidade = VALUES(quantidade);
    
select * from TerceiroVendedorProduto;