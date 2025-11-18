-- Remover um jogador de um racha
DELETE FROM INSCRICAO
WHERE fk_id_jogador = 1 AND fk_id_racha = 2;

-- Excluir avaliação específica
DELETE FROM AVALIACAO
WHERE id_avaliacao = 3;

-- Excluir habilidade cadastrada incorretamente
DELETE FROM TIPO_HABILIDADE
WHERE nome_habilidade = 'Drible';
