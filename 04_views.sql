-- 4.1
create view vwProdutosAtivos as
select p.codigo, p.descricao, cat.nome, v.valorvenda, p.estoque
from produtos p
inner join vendas v on p.codigo = v.produto
inner join categorias cat on p.CategoriaID = cat.codigo
where Ativo = 1;

-- 4.2
create view vwResumoClientes as 
select c.codigo, c.nome, v.quantidade, v.quantidade*v.valorvenda, v.datavenda,
case	
	when v.quantidade*v.valorvenda = 0 then 'Sem compras'
    when v.quantidade*v.valorvenda <= 249.99 then 'Bronze'
    when v.quantidade*v.valorvenda between 250 and 599.99 then 'Prata'
    when v.quantidade*v.valorvenda >= 600 then 'Ouro'
end as 'Perfil'
from vendas v
inner join clientes c on v.cliente = c.codigo
order by v.datavenda desc;
-- drop view vwResumoClientes;
select * from vwResumoClientes;

-- 4.3
select nome from vwResumoClientes
where Perfil = "Ouro";