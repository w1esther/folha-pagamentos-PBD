use folha_salaria_2_pbd;

-- Qual o salario final de cada funcionario em cada mês?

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

-- Qual o valor desembolsado pela empresa para pagar os salarios no semestre de julho a dezembro de 2026?

select sum(remuneracao_liquida) from folha_salarial;

-- -- qual foi o valor trimestral desembolsado pela empresa para pagar os salarios de outubro a dezembro?

-- ORGANIZAR DATAS!!!

select sum(remuneracao_liquida) from folha_salarial
WHERE id BETWEEN 1 AND 3;

-- qual foi o valor trimestral desembolsado pela empresa para pagar os salarios de julho a setembro?

select sum(remuneracao_liquida) from folha_salarial
WHERE id BETWEEN 4 AND 6;

-- A qual cargo e setor pertence cada funcionário?

select cargo.Nome as cargo, setor.Nome as setor, funcionario.nome as funcionario
from funcionario
inner join cargo on funcionario.id_cargo = cargo.ID 
inner join setor on funcionario.id_setor = setor.ID;

-- Qual foi o menor e maior salario de cada mês?

select min(salario_final) as menor_salario, max(salario_final) as maior_salario, data_calculo as data  
from calculo_remuneracao
WHERE id_folha  BETWEEN 1 AND 6
group by data_calculo;

-- Qual foi a média salarial em cada mês?

select avg(salario_final) as media_salarial, data_calculo as data
from calculo_remuneracao
group by data_calculo;

-- Quais são os setores e cargos associados a eles da empresa?

select cargo.nome as cargo, setor.nome as setor
from cargo_setor
inner join cargo on cargo_setor.id_cargo = cargo.ID 
inner join setor on cargo_setor.id_setor = setor.ID;

-- quantos funcionarios ativos a empressa tem atualmente?

select count(1) as qntd_funcionarios_ativos
from funcionario
where situacao_atividade is not false;

-- quantas faltas tem cada funcionario?

select funcionario.nome as funcionario, faltas.qntd_faltas_n_justificadas as faltas, faltas.data_registro as data
from faltas
right join funcionario on faltas.CPF_funcionario = funcionario.CPF
order by data_registro desc;

-- quantas horas de atraso acumuladas tem cada funcionario?

select funcionario.nome as funcionario, atrasos.numero_horas as numero_horas_acumuladas, atrasos.data_registro as data
from atrasos
right join funcionario on atrasos.CPF_funcionario = funcionario.CPF
order by data_registro desc;

-- quando cada funcionário entrou na empresa?

select nome, CPF, data_admissao
from funcionario
order by data_admissao asc;

-- quais os contatos de cada funcionário?

select nome, celular_pessoal as celular, email
from funcionario
order by nome asc;
