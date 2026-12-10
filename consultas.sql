use folha_salaria_2_pbd;

-- Qual o salario final de cada funcionario em cada mês?

select funcionario.nome, calculo_remuneracao.salario_final, calculo_remuneracao.id_folha, calculo_remuneracao.data_calculo as data
from funcionario
inner join calculo_remuneracao on funcionario.CPF = calculo_remuneracao.CPF_funcionario 
where data_calculo = '2026-10-31'
order by nome asc;

select funcionario.nome, calculo_remuneracao.salario_final, calculo_remuneracao.id_folha, calculo_remuneracao.data_calculo as data
from funcionario
inner join calculo_remuneracao on funcionario.CPF = calculo_remuneracao.CPF_funcionario 
where data_calculo = '2026-11-30'
order by nome asc;

select funcionario.nome, calculo_remuneracao.salario_final, calculo_remuneracao.id_folha, calculo_remuneracao.data_calculo as data
from funcionario
inner join calculo_remuneracao on funcionario.CPF = calculo_remuneracao.CPF_funcionario 
where data_calculo = '2026-09-30'
order by nome asc;

select funcionario.nome, calculo_remuneracao.salario_final, calculo_remuneracao.id_folha, calculo_remuneracao.data_calculo as data
from funcionario
inner join calculo_remuneracao on funcionario.CPF = calculo_remuneracao.CPF_funcionario 
where id_folha = 4
order by nome asc;

select funcionario.nome, calculo_remuneracao.salario_final, calculo_remuneracao.id_folha, calculo_remuneracao.data_calculo as data
from funcionario
inner join calculo_remuneracao on funcionario.CPF = calculo_remuneracao.CPF_funcionario 
where data_calculo = '2026-08-31'
order by nome asc;

select funcionario.nome, calculo_remuneracao.salario_final, calculo_remuneracao.id_folha, calculo_remuneracao.data_calculo as data
from funcionario
inner join calculo_remuneracao on funcionario.CPF = calculo_remuneracao.CPF_funcionario 
where data_calculo = '2026-07-31'
order by nome asc;

-- para saber de outros meses basta mudar a data no where para a data desejada

-- Qual o valor desembolsado pela empresa para pagar os salários ao longo de todo o tempo?

select sum(remuneracao_liquida) from folha_salarial;

-- -- qual foi o valor trimestral desembolsado pela empresa para pagar os salarios de outubro a dezembro?

select sum(remuneracao_liquida) from folha_salarial
WHERE data_folha BETWEEN '2026-10-31' AND '2026-12-31';

-- qual foi o valor trimestral desembolsado pela empresa para pagar os salarios de julho a setembro?

select sum(remuneracao_liquida) from folha_salarial
WHERE data_folha BETWEEN '2026-07-31' AND '2026-09-30';

-- para saber de outros intervalos de datas basta mudar o where para os valores de datas desejados

-- A qual cargo e setor pertence cada funcionário?

select cargo.Nome as cargo, setor.Nome as setor, funcionario.nome as funcionario
from funcionario
inner join cargo on funcionario.id_cargo = cargo.ID 
inner join setor on funcionario.id_setor = setor.ID
order by funcionario.nome asc;

-- Qual foi o menor e maior salario de cada mês?

select min(salario_final) as menor_salario, max(salario_final) as maior_salario, data_calculo as data  
from calculo_remuneracao
WHERE data_calculo BETWEEN '2026-07-31' AND '2026-12-31'
group by data_calculo
order by data_calculo asc;

-- Qual foi a média salarial em cada mês?

select avg(salario_final) as media_salarial, data_calculo as data
from calculo_remuneracao
group by data_calculo
order by data_calculo asc;

-- Quais são os setores e cargos associados a eles da empresa?

select cargo.nome as cargo, setor.nome as setor
from cargo_setor
inner join cargo on cargo_setor.id_cargo = cargo.ID 
inner join setor on cargo_setor.id_setor = setor.ID;

-- quantos funcionarios ativos a empressa tem atualmente?

select count(1) as qntd_funcionarios_ativos
from funcionario
where situacao_atividade is true;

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

-- qual o salario base de cada funcionario?

select funcionario.nome as funcionario, cargo.salario_base as salario_base
from funcionario
inner join cargo on funcionario.id_cargo = cargo.ID
order by funcionario.nome asc;

-- qual o endereço de cada funcionário ?

select nome as funcionario, estado, cidade, bairro, rua, numero
from funcionario
order by nome asc;

-- quanto cada funcionário ganhou ao longo do tempo (julho a dezembro)?

select funcionario.nome as nome, calculo_remuneracao.salario_final as salario, calculo_remuneracao.data_calculo as data
from funcionario
inner join calculo_remuneracao on funcionario.CPF = calculo_remuneracao.CPF_funcionario
where CPF_funcionario = '90000000001'
order by data_calculo asc;
-- para saber essa informação de um funcionário específico basta mudar o CPF do funcionário no where para o CPF desejado

-- quanto cada funcionário ganhou ao total?

select funcionario.nome as funcionario, sum(calculo_remuneracao.salario_final) as salario_total
from funcionario
inner join calculo_remuneracao on funcionario.CPF = calculo_remuneracao.CPF_funcionario
group by funcionario.nome
order by funcionario.nome asc;

-- quantos cargos existem na empresa?

select count(1)
from cargo;

-- quantos setores existem na empresa?

select count(1)
from setor;
