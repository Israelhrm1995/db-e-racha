-- Jogadores
INSERT INTO JOGADOR (nome, email, senha, data_nascimento, posicao_preferida)
VALUES
('Lucas Silva', 'lucas@email.com', '123', '1998-05-01', 'Ataque'),
('Rafael Gomes', 'rafa@gmail.com', '123', '1995-09-10', 'Defesa'),
('Marcos Tavares', 'marcos@gmail.com', '123', '1992-02-21', 'Goleiro');

-- Quadras
INSERT INTO QUADRA (fk_id_proprietario, nome_quadra, endereco, tipo_piso, valor_hora)
VALUES
(1, 'Arena Bola Show', 'Rua A, 123', 'Society', 120),
(2, 'Quadra FutLife', 'Av. B, 987', 'Salão', 80);

-- Rachas
INSERT INTO RACHA (fk_id_quadra, fk_id_organizador, data_hora_inicio, data_hora_fim, max_jogadores, status)
VALUES
(1, 1, '2025-05-20 19:00:00', '2025-05-20 20:30:00', 10, 'Agendado'),
(2, 2, '2025-05-21 18:00:00', '2025-05-21 19:30:00', 12, 'Confirmado');

-- Inscrições
INSERT INTO INSCRICAO (fk_id_jogador, fk_id_racha, time)
VALUES
(1, 1, 'A'),
(2, 1, 'B'),
(3, 1, 'A'),
(1, 2, 'B');

-- Tipos de habilidade
INSERT INTO TIPO_HABILIDADE (nome_habilidade)
VALUES ('Passe'), ('Finalização'), ('Drible'), ('Defesa');

-- Avaliações
INSERT INTO AVALIACAO (fk_id_racha, fk_id_avaliador, fk_id_avaliado, comentario_geral)
VALUES
(1, 1, 2, 'Jogou muito bem'),
(1, 2, 1, 'Bom atacante'),
(2, 2, 1, 'Partida regular');

-- Avaliação Nota
INSERT INTO AVALIACAO_NOTA (fk_id_avaliacao, fk_id_habilidade, nota)
VALUES
(1, 1, 8),
(1, 2, 9),
(2, 3, 7),
(3, 4, 6);
