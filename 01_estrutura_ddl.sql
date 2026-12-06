create database  hotel_frigobar;
use hotel_frigobar;

-- tabelas de cadastro base 
create table apartamentos (
id_apartamento int auto_increment primary key,
numero_quarto int not null unique,
andar int not null check (andar between 1 and 5),
status enum ('livre', 'ocupado', 'manutenção') not null default 'livre'
);

create table produtos_frigobar (
id_produto int auto_increment primary key,
nome_produto varchar (80) not null unique,
preco_unitario decimal(10,2) not null check (preco_unitario>0),
estoque_central int not null default 0 check (estoque_central >=0)
);

create table hospedes (
id_hospede int auto_increment primary key,
nome varchar (100) not null,
documento varchar(20) not null unique,
telefone varchar (20)
);

-- tabelas de movimentação e consumo
create table hospedagens (
id_hospedagem int auto_increment primary key, 
id_apartamento int not null, 
id_hospede int not null, 
data_checkin datetime not null default current_timestamp, 
data_checkout datetime,
status enum ('ativo', 'encerrado') not null default 'ativo',
foreign key (id_apartamento) references apartamentos (id_apartamento),
foreign key (id_hospede) references hospedes (id_hospede)
);

create table consumo_frigobar (
id_consumo int auto_increment primary key,
id_hospedagem int not null,
id_produto int not null,
quantidade int not null default 1 check (quantidade >0),
data_hora_retirada datetime not null default current_timestamp, 
reposto boolean not null default false,
foreign key (id_hospedagem) references hospedagens (id_hospedagem),
foreign key (id_produto) references produtos_frigobar (id_produto) 
);

-- desconta do estoque central sempre que um item for retirado do frigobar 
delimiter //

create trigger trg_baixa_estoque_frigobar
after insert on consumo_frigobar
for each row
begin
    update produtos_frigobar
    set estoque_central = estoque_central - new.quantidade
    where id_produto = new.id_produto;
end //

delimiter ;



