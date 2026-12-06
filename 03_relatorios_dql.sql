select 

-- relatório da governança: itens pendentes de reposição organizados por andar e quarto
apto.andar as 'Andar',
apto.numero_quarto as 'Apartamento',
prod.nome_produto as 'Produto', 
cons.quantidade as  'Qtd. a Repor', 
cons.data_hora_retirada as 'Horário da Retirada'
from consumo_frigobar cons 
inner join hospedagens hosp on cons.id_hospedagem = hosp.id_hospedagem
inner join apartamentos apto on hosp.id_apartamento = apto.id_apartamento
inner join produtos_frigobar prod on cons.id_produto = prod.id_produto
where cons.reposto = false 
order by apto.andar, apto.numero_quarto;

-- relatório da recepção: fechamento de consumo por hospedagem ativa
select 
apto.numero_quarto as 'Apartamento', 
hosp.nome as 'Hóspede',
sum(cons.quantidade) as 'Total de Itens',
sum(cons.quantidade * prod.preco_unitario) as 'Total Frigobar (R$)'
FROM hospedagens H
inner join apartamentos apto on h.id_apartamento = apto.id_apartamento
inner join hospedes hosp on h.id_hospede = hosp.id_hospede
inner join consumo_frigobar cons on h.id_hospedagem = cons.id_hospedagem 
inner join produtos_frigobar prod on cons.id_produto = prod.id_produto 
where h.status = 'ativo'
group by apto.numero_quarto, hosp.nome
order by apto.numero_quarto;

