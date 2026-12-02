-- 5.1 `trg_Vendas_BeforeInsert` 
delimiter $$

create trigger trg_Vendas_BeforeInsert
before insert on Vendas
for each row
begin
	if 
		signal sqlstate '45000'
        set message_text = 'Valor inválido';
        end if;
end $$

delimiter ;
