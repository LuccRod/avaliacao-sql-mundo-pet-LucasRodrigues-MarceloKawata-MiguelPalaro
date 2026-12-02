-- 2.1 (filtros combinados)
select codigo, nome, cidade, datanascimento
from clientes
where estado = "SP" and datanascimento between "1985-01-01" and "1992-12-31" and nome like "A%" or "B%"
order by nome;

-- 2.2 (valores nulos)
select nome, cep, email,
case
	when cep = null then "Sem CEP"
    when email = null then "Sem email"
end as "Informações"
from clientes;

-- 2.3 (INNER JOIN)
select c.nome, p.descricao, v.datavenda, v.quantidade, v.valorvenda, v.quantidade*v.valorvenda as "Total"
from vendas v
inner join clientes c on v.cliente = c.codigo
inner join produtos p on v.produto = p.codigo
order by v.datavenda;

-- 2.4 (LEFT JOIN)
select c.codigo, c.nome, v.datavenda
from vendas v
left join clientes c on v.cliente = c.codigo
where v.datavenda = null;

-- 2.5 (RIGHT JOIN)
select p.nome, v.datavenda
from vendas v
right join produtos p on v.produto = p.codigo
where v.datavenda = null;

-- 2.6 (CASE)
select c.nome, v.quantidade*v.valorvenda as 'total',
case	
	when v.quantidade*v.valorvenda = 0 then 'Sem compras'
    when v.quantidade*v.valorvenda <= 249.99 then 'Bronze'
    when v.quantidade*v.valorvenda between 250 and 599.99 then 'Prata'
    when v.quantidade*v.valorvenda >= 600 then 'Ouro'
end as 'Perfil'
from vendas v
inner join clientes c on v.cliente = c.codigo;
