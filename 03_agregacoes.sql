-- 3.1 
Select c.Nome AS Cliente, count(v.Cliente) AS quantidade_de_vendas, sum(v.Quantidade) aS Quantidade_de_produtos, Quantidade*ValorVenda AS FATURAMENTO, avg(ValorVenda) AS ticket_medio 
From Clientes c 
left join Vendas v on c.Codigo = v.Cliente
Group by c.Nome, c.Codigo
order by Faturamento DESC;

-- 3.2
Select c.Codigo, c.Nome AS Clientes, min(v.ValorVenda) as menor_valor_pago, max(v.ValorVenda) as maior_valor_pago
From Clientes c 
inner join Vendas v on c.Codigo = v.Cliente
Group by c.Nome, c.Codigo;	

-- 3.3 n sei fazer essa fml cabou pra nois
Select p.CategoriaId, v.Quantidade*v.ValorVenda as faturamento 
from Vendas v
inner join Produtos p on p.Codigo = v.Produto
inner join Categorias c on c.Codigo = p.CategoriaId
where v.Quantidade*v.ValorVenda > 750
Group by c.Codigo;

 -- 3.4 
 Select p.descricao, p.ValorVenda, avg(v.ValorVenda) as preco_de_venda_media, v.Quantidade * (p.ValorVenda-v.ValorVenda) AS Desconto
 From Produtos p
 inner join Vendas v on p.Codigo = v.Produto
 group by p.Codigo;