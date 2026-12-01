INSERT INTO Organizador (id_organizador, nome, tipo, CPF) 
 VALUES 
(1, 'Davi', 'Pessoa Física', '111.111.111-11'),
(2, 'Lucas', 'Pessoa Física', '222.222.222-22'),
(3, 'Gabriel', 'Pessoa Física', '333.333.333-33'),
(4, 'Vitor', 'Pessoa Física', '444.444.444-44'),
(5, 'Danilo', 'Pessoa Física', '555.555.555-55');


INSERT INTO Organizador (id_organizador, nome, tipo, CNPJ) 
VALUES 
(6, 'Manuela', 'Pessoa Jurídica', '11.111.111/1111-11'),
(7, 'Marcella', 'Pessoa Jurídica', '22.222.222/2222-22'),
(8, 'Isabela', 'Pessoa Jurídica', '33.333.333/3333-33'),
(9, 'Priscila', 'Pessoa Jurídica', '44.444.444/4444-44'),
(10, 'Aline', 'Pessoa Jurídica', '55.555.555/5555-55');


INSERT INTO Local (id_local, endereco, bairro, cidade, estado, CEP, capacidade)
VALUES
(1, 'Rua das Flores, 120', 'Centro', 'Mogi das Cruzes', 'SP', '08710-100', 500),
(2, 'Avenida Brasil, 450', 'Vila Oliveira', 'Mogi das Cruzes', 'SP', '08790-200', 800),
(3, 'Rua São João, 85', 'Centro', 'Suzano', 'SP', '08674-100', 300),
(4, 'Avenida Paulista, 1000', 'Bela Vista', 'São Paulo', 'SP', '01310-100', 1500),
(5, 'Rua do Comércio, 250', 'Centro', 'Guarulhos', 'SP', '07010-120', 600),
(6, 'Avenida Central, 700', 'Jardim América', 'Poá', 'SP', '08550-300', 400),
(7, 'Rua dos Eventos, 90', 'Centro', 'Itaquaquecetuba', 'SP', '08570-010', 250),
(8, 'Avenida das Nações, 1500', 'Jardim Europa', 'São Paulo', 'SP', '01449-000', 2000),
(9, 'Rua Primavera, 310', 'Vila São Paulo', 'Ferraz de Vasconcelos', 'SP', '08500-100', 350),
(10, 'Rua do Parque, 600', 'Centro', 'Arujá', 'SP', '07400-200', 700);


INSERT INTO Eventos (id_evento, id_organizador, id_local, titulo, descricao, categoria, data_inicio, data_fim, status)
VALUES
(1, 1, 1, 'Festival de Música 2027', 'Festival com apresentações de bandas e artistas locais.', 'Música', '2027-03-15 14:00:00', '2027-03-15 23:00:00', 'Agendado'),
(2, 2, 2, 'Feira de Tecnologia', 'Exposição de inovações tecnológicas e projetos digitais.', 'Tecnologia', '2027-04-10 09:00:00', '2027-04-10 18:00:00', 'Agendado'),
(3, 3, 3, 'Workshop de Fotografia', 'Aulas práticas sobre fotografia e edição de imagens.', 'Educação', '2027-05-20 10:00:00', '2027-05-20 16:00:00', 'Agendado'),
(4, 4, 4, 'Festival Gastronômico', 'Evento com comidas típicas e pratos de diferentes regiões.', 'Gastronomia', '2027-06-12 11:00:00', '2027-06-12 22:00:00', 'Agendado'),
(5, 5, 5, 'Campeonato de Games', 'Competição de jogos eletrônicos entre participantes.', 'Games', '2027-07-08 13:00:00', '2027-07-08 20:00:00', 'Agendado'),
(6, 6, 6, 'Feira de Empreendedorismo', 'Encontro de pequenos empreendedores e investidores.', 'Negócios', '2027-08-18 09:00:00', '2027-08-18 17:00:00', 'Agendado'),
(7, 7, 7, 'Exposição de Arte', 'Exposição de pinturas, esculturas e obras independentes.', 'Arte', '2027-09-05 10:00:00', '2027-09-05 19:00:00', 'Agendado'),
(8, 8, 8, 'Congresso de Tecnologia', 'Palestras sobre desenvolvimento de software e inovação.', 'Tecnologia', '2027-10-22 08:00:00', '2027-10-22 18:00:00', 'Agendado'),
(9, 9, 9, 'Festival Cultural', 'Apresentações culturais, música e dança.', 'Cultura', '2027-11-14 14:00:00', '2027-11-14 22:00:00', 'Agendado'),
(10, 10, 10, 'Corrida Beneficente', 'Evento esportivo para arrecadação de fundos beneficentes.', 'Esporte', '2027-12-05 07:00:00', '2027-12-05 12:00:00', 'Agendado');


INSERT INTO Lote (id_lote, id_evento, tipo, preco_unitario, quantidade_disponivel, quantidade_total, inicio_venda, fim_venda)
VALUES
(1, 1, 'Pista', 50.00, 498, 500, '2026-11-01', '2027-03-14'),
(2, 2, 'VIP', 120.00, 299, 300, '2026-11-01', '2027-04-09'),
(3, 3, 'Geral', 80.00, 198, 200, '2026-11-01', '2027-05-19'),
(4, 4, 'Pista', 65.00, 998, 1000, '2026-11-01', '2027-06-11'),
(5, 5, 'VIP', 150.00, 399, 400, '2026-11-01', '2027-07-07'),
(6, 6, 'Geral', 40.00, 348, 350, '2026-11-01', '2027-08-17'),
(7, 7, 'Geral', 30.00, 248, 250, '2026-11-01', '2027-09-04'),
(8, 8, 'VIP', 200.00, 1499, 1500, '2026-11-01', '2027-10-21'),
(9, 9, 'Pista', 45.00, 298, 300, '2026-11-01', '2027-11-13'),
(10, 10, 'Geral', 25.00, 298, 300, '2026-11-01', '2027-12-04');


INSERT INTO Participante (id_participante, nome, CPF, EMAIL)
VALUES
(1, 'Ana Souza', '12345678901', 'ana@email.com'),
(2, 'Bruno Lima', '23456789012', 'bruno@email.com'),
(3, 'Carla Mendes', '34567890123', 'carla@email.com'),
(4, 'Diego Santos', '45678901234', 'diego@email.com'),
(5, 'Eduarda Costa', '56789012345', 'eduarda@email.com'),
(6, 'Felipe Rocha', '67890123456', 'felipe@email.com'),
(7, 'Gabriela Alves', '78901234567', 'gabriela@email.com'),
(8, 'Henrique Martins', '89012345678', 'henrique@email.com'),
(9, 'Isabela Oliveira', '90123456789', 'isabela@email.com'),
(10, 'João Ferreira', '01234567890', 'joao@email.com');


INSERT INTO Pedido (id_pedido, id_participante, status, valor_total, taxa_servico)
VALUES
(1, 1, 'Pago', 100.00, 10.00),
(2, 2, 'Pago', 120.00, 12.00),
(3, 3, 'Pendente', 160.00, 16.00),
(4, 4, 'Pago', 130.00, 13.00),
(5, 5, 'Pago', 150.00, 15.00),
(6, 6, 'Pendente', 80.00, 8.00),
(7, 7, 'Pago', 60.00, 6.00),
(8, 8, 'Pago', 200.00, 20.00),
(9, 9, 'Pendente', 90.00, 9.00),
(10, 10, 'Pago', 50.00, 5.00);


INSERT INTO Item_pedido (id_item_pedido, id_pedido, id_lote, quantidade, preco_unitario_venda)
VALUES
(1, 1, 1, 2, 50.00),
(2, 2, 2, 1, 120.00),
(3, 3, 3, 2, 80.00),
(4, 4, 4, 2, 65.00),
(5, 5, 5, 1, 150.00),
(6, 6, 6, 2, 40.00),
(7, 7, 7, 2, 30.00),
(8, 8, 8, 1, 200.00),
(9, 9, 9, 2, 45.00),
(10, 10, 10, 2, 25.00);


INSERT INTO Pagamento (id_pagamento, id_pedido, data_hora_confirmacao, metodo_pagamento, valor_liquidado)
VALUES
(1, 1, '2026-11-22 10:00:00', 'PIX', 110.00),
(2, 2, '2026-11-22 10:30:00', 'Cartão de Crédito', 132.00),
(3, 4, '2026-11-22 11:00:00', 'PIX', 143.00),
(4, 5, '2026-11-22 11:30:00', 'Boleto', 165.00),
(5, 7, '2026-11-22 12:00:00', 'PIX', 66.00),
(6, 8, '2026-11-22 12:30:00', 'Cartão de Crédito', 220.00),
(7, 10, '2026-11-22 13:00:00', 'PIX', 55.00);


-- UPDATE 1
-- Alterar o nome de um participante
-- UPDATE Participante
-- SET nome = 'Ana Silva'
-- WHERE id_participante = 1;


-- UPDATE 2
-- Alterar a capacidade de um local
-- UPDATE Local
-- SET capacidade = 600
-- WHERE id_local = 1;


-- DELETE 1
-- Excluir primeiro o item relacionado ao pedido 9
-- DELETE FROM Item_pedido
-- WHERE id_item_pedido = 9;


-- DELETE 2
-- Depois excluir o pedido 9, que não possui pagamento
-- DELETE FROM Pedido
-- WHERE id_pedido = 9;
