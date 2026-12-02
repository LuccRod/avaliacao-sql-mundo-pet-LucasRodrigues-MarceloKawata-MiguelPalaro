-- 01_estrutura

-- 1.1 create category
Create table Categorias (
	Codigo int primary key auto_increment,
	Nome varchar(100) not null unique
    );
    
-- 1.2 alter table categoriaid
Alter table Produtos add CategoriaId int;
Alter table Produtos add foreign key (CategoriaId) references Categorias(Codigo);

-- 1.3 insert e associação 

	-- 1.3.1 Insert na tabela
Insert into Categorias (Nome) values
	('Higiene e Limpeza'),
	('Alimentação'),	
    ('Acessórios'),
    ('Brinquedos'),
    ('Saúde e Bem-estar');
    
    -- 1.3.2 Update ligando os valores da categoria com o codigo da descrição do produto
Update Produtos set CategoriaID = 1 where Codigo in (1,6,7,8);
Update Produtos set CategoriaID = 2 where Codigo in (2,3);
Update Produtos set CategoriaID = 3 where Codigo in (4,5);
Update Produtos set CategoriaID = 4 where Codigo in (9,10);
Update Produtos set CategoriaID = 5 where Codigo in (11);
	-- Select * from Produtos;
    -- select * from Vendas;
    
	-- 1.3.3 Mudança estoque (20 para todos menos cod 2 e cod 6, respectivamente, 3 unidades e 0 unidades
Alter table Produtos add Estoque int;
Update Produtos set Estoque = 20 where Codigo > 0;
Update Produtos set Estoque = 3 where Codigo = 2;
Update Produtos set Estoque = 0 where Codigo = 6;

	-- 1.3.4 ADicionar cep 
Alter table Clientes add CEP varchar(9);
Update Clientes set CEP = '12223-670' where Codigo = 3;
Update Clientes set CEP = '12223-760' where Codigo = 7;
	-- Select * from clientes;
