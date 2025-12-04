create database exerciciopratica2;
use exerciciopratica2;

create table professor(
	codProfessor int not null primary key auto_increment,
    nomeProfessor varchar(100),
    especialidade varchar(30));
    show tables;
    describe professor;

create table curso(
	codCurso int not null primary key auto_increment,
    nomeCurso varchar(50),
    cargaHoraria int,
    codProfessor int,
    constraint fkcodProfessor foreign key (codProfessor) references professor (codProfessor));
    show tables;
    describe curso;
    
create table aluno(
	matricula int not null primary key auto_increment,
    nomeAluno varchar(100),
    dataNascimento date,
    emailAluno varchar(100));
    show tables;
    describe aluno;
    
alter table professor add telefone varchar(20);
alter table aluno drop column dataNascimento;
describe professor;
describe curso;
describe aluno;

insert into professor (codProfessor, nomeProfessor, especialidade, telefone) values (1, 'Reinaldo Santos', 'SQL', '3298888-9999');
insert into professor (codProfessor, nomeProfessor, especialidade, telefone) values (2, 'Mariana Oliveira', 'Python', '3299777-1111');
insert into professor (codProfessor, nomeProfessor, especialidade, telefone) values (3, 'Carlos Andrade', 'JavaScript', '3299666-2222');

select * from professor;

insert into curso (codCurso, nomeCurso, cargaHoraria, codProfessor) values (1, 'SQL Básico', '40', 1);
insert into curso (codCurso, nomeCurso, cargaHoraria, codProfessor) values (2, 'SQL Avançado', '60', 2);
insert into curso (codCurso, nomeCurso, cargaHoraria, codProfessor) values (3, 'Python para Iniciantes', '50', 2);
insert into curso (codCurso, nomeCurso, cargaHoraria, codProfessor) values (4, 'JavaScript Essencial', '45', 1);
insert into curso (codCurso, nomeCurso, cargaHoraria, codProfessor) values (5, 'HTML e CSS', '30', 3);

select * from curso;

insert into aluno (nomeAluno, emailAluno) values ('Ana Beatriz', 'ana@gmail.com');
insert into aluno (nomeAluno, emailAluno) values ('Lucas Pereira', 'lucas@gmail.com');
insert into aluno (nomeAluno, emailAluno) values ('Marina Castro', 'marina@gmail.com');
insert into aluno (nomeAluno, emailAluno) values ('Pedro Henrique', 'pedro@gmail.com');
insert into aluno (nomeAluno, emailAluno) values ('João Victor', 'joao@gmail.com');
insert into aluno (nomeAluno, emailAluno) values ('Fernanda Souza', 'fernanda@gmail.com');

select * from aluno;



update curso set codProfessor = 2 where nomeCurso = 'SQL Avançado';
delete from professor where codProfessor = 3;
delete from curso where cargaHoraria = (select min(cargaHoraria) from curso);
select * from curso order by cargaHoraria asc limit 1;
delete from curso
order by cargaHoraria asc
limit 1;

delete from curso
where codCurso = 5;
update curso set codProfessor = 1 where codProfessor = 3;
delete from professor where codProfessor = 3;


select * from professor where especialidade = 'SQL' or especialidade = 'BI' ORDER BY nomeProfessor asc;
SELECT codProfessor, nomeProfessor, especialidade
FROM PROFESSOR;
SELECT *
FROM PROFESSOR
WHERE especialidade LIKE '%SQL%'
   OR especialidade LIKE '%BI%'
ORDER BY nomeProfessor ASC;

select nomeAluno, emailAluno from aluno where not (dataNascimento < '2000-01-01');
update aluno set dataNascimento = '2003-05-10' where matricula = 1;
update aluno set dataNascimento = '2001-05-10' where matricula = 2;
update aluno set dataNascimento = '1999-09-22' where matricula = 3;
update aluno set dataNascimento = '2000-01-02' where matricula = 4;
update aluno set dataNascimento = '1998-11-20' where matricula = 5;
update aluno set dataNascimento = '2002-07-30' where matricula = 6;


alter table aluno add dataNascimento date;

select * from curso where cargaHoraria between 40 and 80 and codProfessor <> 1;
select * from aluno order by matricula desc;




