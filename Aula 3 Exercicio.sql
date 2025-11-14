create database escola
default character set utf8mb4
default collate utf8mb4_general_ci;

use escola;

create table alunos(
id int not null auto_increment,
nome varchar(50),
nascimento date,
turma varchar(8),
email varchar(100),
primary key (id)
)default charset = utf8mb4;

desc alunos;
select * from alunos;
insert into alunos values
(default, 'João Silva','2005/03/15','8A','joao.silva@email.com');


create table professores(
id int not null auto_increment,
nome varchar(50),
disciplina varchar(50),
salario double,
primary key (id)
)default charset = utf8mb4;

desc professores;
select * from professores;
insert into professores values
(default,'Kassia Milene','Geografia','2500.00'),
(default,'Victor Nunes','Matematíca','3800.00'),
(default,'Arthur Costa','português','1900.00'),
(default,'Milena Silva','História','2200.00');

drop table professores;

-- updates, delete e truncate
update alunos
set turma = '9A'
where id = '1';

select * from alunos;

DELETE FROM alunos
WHERE turma = '8B';

truncate table alunos; 

update alunos
set email = 'joaosilva@novoemail.com'
where id = '1';

delete from alunos
where id = '5';

update alunos
set nascimento = '2004/03/15'
where id = '1';

delete from alunos
where email IS NULL OR email = '';

-- aumento dos professores
update professores
set salario = '4050'
where id = '1';

update professores
set salario = '2750'
where id = '2';


select * from professores;

-- remover professores
delete from professores
where id = '1';

delete from professores
where id = '2';

delete from professores
where id = '3';

-- cargo gerente

update professores
set disciplina = 'Gerente', salario = '5100'
where id = '1';

update professores
set disciplina = 'Gerente', salario = '5000'
where id = '2';



