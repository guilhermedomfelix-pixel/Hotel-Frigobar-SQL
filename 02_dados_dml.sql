use hotel_frigobar;

insert into apartamentos (numero_quarto, andar) values 
-- 1° andar 
(101,1), (102,1), (103,1), (104,1),
-- 2° andar 
(201,2), (202,2), (203,2), (204,2),
-- 3° andar 
(301,3), (302,3), (303,3), (304,3),
-- 4° andar 
(401,4), (402,4), (403,4), (404,4),
-- 5° andar 
(501,5), (502,5), (503,5), (504,5);

insert into hospedes (nome, documento, telefone) values 
('Carlos C Nascimento', '12352147812', '964456258'),
('Juliana Hermovich Abraao', '87956432152', '11922365400'),
('Maria Beatrice Silva', '45463741100', '11947852578'),
('Guilherme Alfredo Junior', '01478014113','56941002341'),
('Pedro Alencar Ferreira', '39736502410', '62951230076');

insert into produtos_frigobar (nome_produto, preco_unitario, estoque_central) values 
('Água Mineral sem Gás 500ml', 6.50, 40),
('Água com Gás 500ml', 7.00, 35),
('Refrigerante Cola Lata 350ml', 8.50, 30),
('Suco de Laranja Integral 300ml', 10.00, 25),
('Cerveja Long Neck 330ml', 14.00, 24),
('Chocolate ao Leite 90g', 12.50, 20),
('Castanha de Caju 50g', 15.00, 18);

-- registro de check-ins
select * from produtos_frigobar;
select* from hospedes;
select * from apartamentos;

insert into hospedagens (id_apartamento, id_hospede) values 
(7,4),
-- quarto 203 com Guilherme
(20,1),
-- com Carlos
(15,5),
-- com Pedro
(6,2),
-- com Juliana
(8,3);
-- com Maria Beatrice

update apartamentos set status = 'ocupado' where id_apartamento in (7,20,15,6,8);

-- retiradas registradas pelo sensor do frigobar
insert into consumo_frigobar (id_hospedagem, id_produto, quantidade) values 
(1, 1, 2), -- Quarto 203 retirou 2 Águas sem Gás
(1, 5, 1), -- Quarto 203 retirou 1 Cerveja Long Neck
(2, 3, 2), -- Quarto 504 retirou 2 Refrigerantes Cola
(3, 6, 1), -- Quarto 403 retirou 1 Chocolate ao Leite
(4, 2, 3), -- Quarto 202 retirou 3 Águas com Gás
(5, 7, 1); -- Quarto 204 retirou 1 Castanha de Caju)

-- reposição do frigobar e check-out do quarto 203
update consumo_frigobar
set reposto = true
where id_hospedagem = 1;

update hospedagens
set data_checkout = now(), status = 'encerrado'
where id_hospedagem = 1;

update apartamentos
set status = 'livre'
where id_apartamento = 7;

