-- Atualizar status do racha
UPDATE RACHA SET status = 'Realizado'
WHERE id_racha = 1;

-- Alterar posição preferida de um jogador
UPDATE JOGADOR SET posicao_preferida = 'Meio-campo'
WHERE id_jogador = 1;

-- Corrigir valor da hora de uma quadra
UPDATE QUADRA SET valor_hora = 150
WHERE id_quadra = 1;
