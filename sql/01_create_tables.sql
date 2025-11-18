-- ==========================================
-- CRIAÇÃO DAS TABELAS DO SISTEMA DE RACHAS
-- ==========================================

CREATE TABLE JOGADOR (
    id_jogador SERIAL PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    senha VARCHAR(255) NOT NULL,
    data_nascimento DATE,
    posicao_preferida VARCHAR(50)
);

CREATE TABLE QUADRA (
    id_quadra SERIAL PRIMARY KEY,
    fk_id_proprietario INT NOT NULL,
    nome_quadra VARCHAR(255) NOT NULL,
    endereco VARCHAR(300),
    tipo_piso VARCHAR(50),
    valor_hora DECIMAL(10,2),
    FOREIGN KEY (fk_id_proprietario) REFERENCES JOGADOR(id_jogador)
);

CREATE TABLE RACHA (
    id_racha SERIAL PRIMARY KEY,
    fk_id_quadra INT NOT NULL,
    fk_id_organizador INT NOT NULL,
    data_hora_inicio TIMESTAMP NOT NULL,
    data_hora_fim TIMESTAMP,
    max_jogadores INT,
    status VARCHAR(40),
    FOREIGN KEY (fk_id_quadra) REFERENCES QUADRA(id_quadra),
    FOREIGN KEY (fk_id_organizador) REFERENCES JOGADOR(id_jogador)
);

CREATE TABLE INSCRICAO (
    fk_id_jogador INT NOT NULL,
    fk_id_racha INT NOT NULL,
    time CHAR(1),
    data_inscricao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (fk_id_jogador, fk_id_racha),
    FOREIGN KEY (fk_id_jogador) REFERENCES JOGADOR(id_jogador),
    FOREIGN KEY (fk_id_racha) REFERENCES RACHA(id_racha)
);

CREATE TABLE TIPO_HABILIDADE (
    id_habilidade SERIAL PRIMARY KEY,
    nome_habilidade VARCHAR(100) NOT NULL
);

CREATE TABLE AVALIACAO (
    id_avaliacao SERIAL PRIMARY KEY,
    fk_id_racha INT NOT NULL,
    fk_id_avaliador INT NOT NULL,
    fk_id_avaliado INT NOT NULL,
    comentario_geral TEXT,
    data_avaliacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (fk_id_racha) REFERENCES RACHA(id_racha),
    FOREIGN KEY (fk_id_avaliador) REFERENCES JOGADOR(id_jogador),
    FOREIGN KEY (fk_id_avaliado) REFERENCES JOGADOR(id_jogador)
);

CREATE TABLE AVALIACAO_NOTA (
    fk_id_avaliacao INT NOT NULL,
    fk_id_habilidade INT NOT NULL,
    nota INT CHECK (nota BETWEEN 0 AND 10),
    PRIMARY KEY (fk_id_avaliacao, fk_id_habilidade),
    FOREIGN KEY (fk_id_avaliacao) REFERENCES AVALIACAO(id_avaliacao),
    FOREIGN KEY (fk_id_habilidade) REFERENCES TIPO_HABILIDADE(id_habilidade)
);
