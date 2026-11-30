use folha_salaria_2_pbd;

select funcionario.nome, calculo_remuneracao.salario_final, calculo_remuneracao.id_folha 
from funcionario
inner join calculo_remuneracao on funcionario.CPF = calculo_remuneracao.CPF_funcionario 
where id_folha = 1
order by nome asc;

select funcionario.nome, calculo_remuneracao.salario_final, calculo_remuneracao.id_folha 
from funcionario
inner join calculo_remuneracao on funcionario.CPF = calculo_remuneracao.CPF_funcionario 
where id_folha = 2
order by nome asc;

select funcionario.nome, calculo_remuneracao.salario_final, calculo_remuneracao.id_folha 
from funcionario
inner join calculo_remuneracao on funcionario.CPF = calculo_remuneracao.CPF_funcionario 
where id_folha = 3
order by nome asc;

select funcionario.nome, calculo_remuneracao.salario_final, calculo_remuneracao.id_folha 
from funcionario
inner join calculo_remuneracao on funcionario.CPF = calculo_remuneracao.CPF_funcionario 
where id_folha = 4
order by nome asc;

select funcionario.nome, calculo_remuneracao.salario_final, calculo_remuneracao.id_folha 
from funcionario
inner join calculo_remuneracao on funcionario.CPF = calculo_remuneracao.CPF_funcionario 
where id_folha = 5
order by nome asc;

select funcionario.nome, calculo_remuneracao.salario_final, calculo_remuneracao.id_folha 
from funcionario
inner join calculo_remuneracao on funcionario.CPF = calculo_remuneracao.CPF_funcionario 
where id_folha = 6
order by nome asc;
