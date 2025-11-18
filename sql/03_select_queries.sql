-- Listar todos os rachas com nome da quadra e nome do organizador
SELECT r.id_racha, q.nome_quadra, j.nome AS organizador, r.data_hora_inicio
FROM RACHA r
JOIN QUADRA q ON r.fk_id_quadra = q.id_quadra
JOIN JOGADOR j ON r.fk_id_organizador = j.id_jogador
ORDER BY r.data_hora_inicio;

-- Jogadores inscritos em um racha
SELECT j.nome, i.time
FROM INSCRICAO i
JOIN JOGADOR j ON i.fk_id_jogador = j.id_jogador
WHERE i.fk_id_racha = 1;

-- Avaliações com notas
SELECT a.id_avaliacao, av.nome AS avaliador, ad.nome AS avaliado, h.nome_habilidade, n.nota
FROM AVALIACAO_NOTA n
JOIN AVALIACAO a ON n.fk_id_avaliacao = a.id_avaliacao
JOIN JOGADOR av ON a.fk_id_avaliador = av.id_jogador
JOIN JOGADOR ad ON a.fk_id_avaliado = ad.id_jogador
JOIN TIPO_HABILIDADE h ON n.fk_id_habilidade = h.id_habilidade;

-- Rachas confirmados
SELECT * FROM RACHA WHERE status = 'Confirmado';

-- 3 jogadores mais velhos
SELECT nome, data_nascimento
FROM JOGADOR
ORDER BY data_nascimento
LIMIT 3;
