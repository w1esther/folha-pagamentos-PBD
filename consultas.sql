use folha_salaria_2_pbd;

-- consultando o salário final de cada funcionário a cada mês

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

-- valor semestral dos salarios

select sum(remuneracao_liquida) from folha_salarial;

-- valor trimestral (outubro - dezembro)

-- ORGANIZAR DATAS!!!

select sum(remuneracao_liquida) from folha_salarial
WHERE id BETWEEN 1 AND 3;

-- valor trimestral (julho - setembro)

select sum(remuneracao_liquida) from folha_salarial
WHERE id BETWEEN 4 AND 6;

-- A qual cargo e setor pertence cada funcionário?

select cargo.Nome as cargo, setor.Nome as setor, funcionario.nome as funcionario
from funcionario
inner join cargo on funcionario.id_cargo = cargo.ID 
inner join setor on funcionario.id_setor = setor.ID; 
