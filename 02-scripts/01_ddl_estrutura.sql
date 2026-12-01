DROP DATABASE IF EXISTS atividade_m2;
CREATE DATABASE atividade_m2;
USE atividade_m2;


CREATE TABLE Organizador (
id_organizador INT NOT NULL,
nome VARCHAR(150) NOT NULL,
tipo VARCHAR(20) NOT NULL,
CPF VARCHAR(14),
CNPJ VARCHAR(18),

CONSTRAINT pk_Organizador PRIMARY KEY (id_organizador),
CONSTRAINT uq_Organizador_cpf UNIQUE (CPF),
CONSTRAINT uq_Organizador_cnpj UNIQUE (CNPJ)
);


CREATE TABLE Local (
id_local INT NOT NULL,
endereco VARCHAR(150) NOT NULL,
cidade VARCHAR(100) NOT NULL,
bairro VARCHAR(100) NOT NULL,
estado VARCHAR(2) NOT NULL,
CEP VARCHAR(9) NOT NULL,
capacidade INT NOT NULL,

CONSTRAINT pk_Local PRIMARY KEY (id_local),
CONSTRAINT chk_Local_capacidade CHECK (capacidade > 0)
);


CREATE TABLE Eventos (
id_evento INT NOT NULL,
id_organizador INT NOT NULL,
id_local INT NOT NULL,
titulo VARCHAR(150) NOT NULL,
descricao VARCHAR(255) NOT NULL,
categoria VARCHAR(50) NOT NULL,
data_inicio DATETIME NOT NULL,
data_fim DATETIME NOT NULL,
status VARCHAR(20) NOT NULL,

CONSTRAINT pk_Eventos PRIMARY KEY (id_evento),
CONSTRAINT fk_Organizador FOREIGN KEY (id_organizador) REFERENCES Organizador(id_organizador),
CONSTRAINT fk_Local FOREIGN KEY (id_local) REFERENCES Local(id_local),
CONSTRAINT chk_Eventos_datas CHECK (data_fim > data_inicio)
);


CREATE TABLE Lote (
id_lote INT NOT NULL,
id_evento INT NOT NULL,
tipo VARCHAR(20) NOT NULL,
preco_unitario DECIMAL(10,2) NOT NULL,
quantidade_disponivel INT NOT NULL,
quantidade_total INT NOT NULL,
inicio_venda DATE NOT NULL,
fim_venda DATE NOT NULL,

CONSTRAINT pk_Lote PRIMARY KEY (id_lote),
CONSTRAINT fk_Eventos FOREIGN KEY (id_evento) REFERENCES Eventos(id_evento),
CONSTRAINT chk_Lote_preco CHECK (preco_unitario >= 0),
CONSTRAINT chk_Lote_disponivel CHECK (quantidade_disponivel >= 0),
CONSTRAINT chk_Lote_total CHECK (quantidade_total >= 0),
CONSTRAINT chk_Lote_quantidade CHECK (quantidade_disponivel <= quantidade_total),
CONSTRAINT chk_Lote_datas CHECK (fim_venda >= inicio_venda)
);


CREATE TABLE Log_alteracao_preco (
id_log_alteracao_preco INT NOT NULL,
id_lote INT NOT NULL,
usuario_responsavel VARCHAR(150) NOT NULL,
data_hora_alteracao DATETIME NOT NULL,
valor_antigo DECIMAL(10,2) NOT NULL,
valor_novo DECIMAL(10,2),

CONSTRAINT pk_Log_alteracao_preco PRIMARY KEY (id_log_alteracao_preco),
CONSTRAINT fk_Lote FOREIGN KEY (id_lote) REFERENCES Lote(id_lote),
CONSTRAINT chk_Log_valor_antigo CHECK (valor_antigo >= 0),
CONSTRAINT chk_Log_valor_novo CHECK (valor_novo >= 0)
);


CREATE TABLE Participante (
id_participante INT NOT NULL,
nome VARCHAR(150) NOT NULL,
CPF VARCHAR(14) NOT NULL,
EMAIL VARCHAR(200) NOT NULL,

CONSTRAINT pk_Participante PRIMARY KEY (id_participante),
CONSTRAINT uq_Participante_cpf UNIQUE (CPF),
CONSTRAINT uq_Participante_email UNIQUE (EMAIL)
);


CREATE TABLE Pedido (
id_pedido INT NOT NULL,
id_participante INT NOT NULL,
status VARCHAR(20) NOT NULL DEFAULT 'Pendente',
valor_total DECIMAL(10,2) NOT NULL,
taxa_servico DECIMAL(10,2),

CONSTRAINT pk_Pedido PRIMARY KEY (id_Pedido),
CONSTRAINT fk_Participante FOREIGN KEY (id_participante) REFERENCES Participante(id_participante),
CONSTRAINT chk_Pedido_valor CHECK (valor_total >= 0),
CONSTRAINT chk_Pedido_taxa CHECK (taxa_servico >= 0)
);


CREATE TABLE Pagamento (
id_pagamento INT NOT NULL,
id_pedido INT NOT NULL,
data_hora_confirmacao DATETIME NOT NULL,
metodo_pagamento VARCHAR(30) NOT NULL,
valor_liquidado DECIMAL(10,2) NOT NULL,

CONSTRAINT pk_Pagamento PRIMARY KEY (id_pagamento),
CONSTRAINT fk_Pedido FOREIGN KEY (id_pedido) REFERENCES Pedido(id_pedido),
CONSTRAINT chk_Pagamento_valor CHECK (valor_liquidado >= 0)
);


CREATE TABLE Item_pedido (
id_item_pedido INT NOT NULL,
id_pedido INT NOT NULL,
id_lote INT NOT NULL,
quantidade INT NOT NULL,
preco_unitario_venda DECIMAL(10,2) NOT NULL,

CONSTRAINT pk_Item_pedido PRIMARY KEY (id_item_pedido),
CONSTRAINT fk_Item_Pedido FOREIGN KEY (id_pedido) REFERENCES Pedido(id_pedido),
CONSTRAINT fk_Item_Lote FOREIGN KEY (id_lote) REFERENCES Lote(id_lote),
CONSTRAINT chk_Item_quantidade CHECK (quantidade > 0),
CONSTRAINT chk_Item_preco CHECK (preco_unitario_venda >= 0)
);

CREATE INDEX idx_evento_data_status
ON Eventos(data_inicio, status);

CREATE INDEX idx_pedido_participante
ON Pedido(id_participante);
