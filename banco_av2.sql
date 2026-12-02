-- questão 2
SELECT
    nome,
    telefone
FROM
    escola 
ORDER BY nome ASC
LIMIT 4;

-- questão 3
SELECT
    p.nome,
    p.email,
    e.nome
FROM
    professor p
INNER JOIN
    escola e ON p.fk_escola = e.id_escola
WHERE e.nome = 'Escola Estadual Horizonte do Saber'  OR  e.nome = 'Colégio Municipal Araucária'
ORDER BY p.nome ASC;

-- questão 5
SELECT
    a.nome,
    a.data_nascimento,
    t.serie,
    e.nome
FROM
    aluno a
INNER JOIN
    turma t ON a.fk_turma = t.id_turma
INNER JOIN
    escola e ON t.fk_escola = e.id_escola
WHERE t.serie = '1º Ano Ensino Médio - A' OR t.serie = '2º Ano Ensino Médio - B'
ORDER BY a.nome ASC;
