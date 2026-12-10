use folha_salaria_2_pbd;

-- Qual o salario final de cada funcionario em cada mês?

select funcionario.nome, calculo_remuneracao.salario_final, calculo_remuneracao.id_folha, calculo_remuneracao.data_calculo as data
from funcionario
inner join calculo_remuneracao on funcionario.CPF = calculo_remuneracao.CPF_funcionario 
where id_folha = 1
order by nome asc;

select funcionario.nome, calculo_remuneracao.salario_final, calculo_remuneracao.id_folha, calculo_remuneracao.data_calculo as data
from funcionario
inner join calculo_remuneracao on funcionario.CPF = calculo_remuneracao.CPF_funcionario 
where id_folha = 2
order by nome asc;

select funcionario.nome, calculo_remuneracao.salario_final, calculo_remuneracao.id_folha, calculo_remuneracao.data_calculo as data
from funcionario
inner join calculo_remuneracao on funcionario.CPF = calculo_remuneracao.CPF_funcionario 
where id_folha = 3
order by nome asc;

select funcionario.nome, calculo_remuneracao.salario_final, calculo_remuneracao.id_folha, calculo_remuneracao.data_calculo as data
from funcionario
inner join calculo_remuneracao on funcionario.CPF = calculo_remuneracao.CPF_funcionario 
where id_folha = 4
order by nome asc;

select funcionario.nome, calculo_remuneracao.salario_final, calculo_remuneracao.id_folha, calculo_remuneracao.data_calculo as data
from funcionario
inner join calculo_remuneracao on funcionario.CPF = calculo_remuneracao.CPF_funcionario 
where id_folha = 5
order by nome asc;

select funcionario.nome, calculo_remuneracao.salario_final, calculo_remuneracao.id_folha, calculo_remuneracao.data_calculo as data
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

-- ATUALIZAÇÕES À PARTIR DAQUI

-- qual o salario base de cada funcionario?

select funcionario.nome as funcionario, cargo.salario_base as salario
from funcionario
inner join cargo on funcionario.id_cargo = cargo.ID
order by funcionario.nome asc;

-- qual o endereço de cada funcionário ?

select nome as funcionario, estado, cidade, bairro, rua, numero
from funcionario
order by nome asc;

-- quanto cada funcionário ganhou ao total de seis meses (julho a dezembro)?

select f.nome as funcionario, c.id_folha as folha, c.salario_final
from funcionario as f
inner join calculo_remuneracao as c on f.CPF = c.CPF_funcionario
where f.CPF = '9000000001'
order by c.id_folha;

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000001';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000002';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000003';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000004';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000005';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000006';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000007';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000008';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000009';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000010';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000011';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000012';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000013';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000014';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000015';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000016';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000017';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000018';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where CPF_funcionario = '90000000019';

select sum(salario_final) as soma_salarial, funcionario.nome as funcionario
from calculo_remuneracao
inner join funcionario on calculo_remuneracao.CPF_funcionario = funcionario.CPF
where c1.CPF_funcionario = '90000000020';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000021';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000022';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000023';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000024';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000025';


select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000026';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000027';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000028';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000029';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000030';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000031';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000032';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000033';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000034';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000035';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000036';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000037';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000038';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000039';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000040';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000041';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000042';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000043';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000044';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000045';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000046';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000047';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000048';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000049';

select funcionario.nome as funcionario, c1.salario_final as folha_1,
c2.salario_final as folha_2, c3.salario_final as folha_3, c4.salario_final as folha_4,
c5.salario_final as folha_5, c6.salario_final as folha_6, (
        c1.salario_final +
        c2.salario_final +
        c3.salario_final +
        c4.salario_final +
        c5.salario_final +
        c6.salario_final
    ) AS soma_final
from funcionario
inner join calculo_remuneracao as c1 on funcionario.CPF = c1.CPF_funcionario and c1.id_folha = 1
inner join calculo_remuneracao as c2 on funcionario.CPF = c2.CPF_funcionario and c2.id_folha = 2
inner join calculo_remuneracao as c3 on funcionario.CPF = c3.CPF_funcionario and c3.id_folha = 3
inner join calculo_remuneracao as c4 on funcionario.CPF = c4.CPF_funcionario and c4.id_folha = 4
inner join calculo_remuneracao as c5 on funcionario.CPF = c5.CPF_funcionario and c5.id_folha = 5
inner join calculo_remuneracao as c6 on funcionario.CPF = c6.CPF_funcionario and c6.id_folha = 6
where c1.CPF_funcionario = '90000000050';
