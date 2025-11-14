create database RH
default character set utf8mb4
default collate utf8mb4_general_ci;

create table funcionarios(
nome varchar(50) not null, -- campo obrigatorio
cargo varchar(50),
salario decimal (5,3)
)default charset = utf8mb4;

desc funcionarios;
select * from funcionarios;

alter table funcionarios
add column id int not null auto_increment first,
add primary key (id);
alter table funcionarios;

insert into funcionarios values
(default,'Cleberson','Marketing', 4.000);

alter table funcionarios
rename column salario to remuneracão;

update funcionarios 
set nome = 'Alberto'
where id = '1';

delete from funcionarios
where id = '1';

truncate table funcionarios;

select * from funcionarios;
