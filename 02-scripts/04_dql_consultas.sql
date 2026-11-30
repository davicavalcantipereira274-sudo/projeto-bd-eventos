-- CONSULTA 1
-- Objetivo: apresentar os participantes, seus pedidos e os eventos
-- relacionados aos ingressos comprados.

SELECT P.nome, Pe.id_pedido, E.titulo, I.quantidade
FROM Participante P

INNER JOIN Pedido Pe
ON P.id_participante = Pe.id_participante

INNER JOIN Item_pedido I
ON Pe.id_pedido = I.id_pedido

INNER JOIN Lote L
ON I.id_lote = L.id_lote

INNER JOIN Eventos E
ON L.id_evento = E.id_evento;


-- CONSULTA 2
-- Objetivo: identificar os participantes que ainda não realizaram pedidos.

SELECT P.id_participante, P.nome, P.EMAIL
FROM Participante P

LEFT JOIN Pedido Pe
ON P.id_participante = Pe.id_participante

WHERE Pe.id_pedido IS NULL

ORDER BY P.nome;


-- CONSULTA 3
-- Objetivo: contar a quantidade de pedidos realizados por cada participante.

SELECT P.nome, COUNT(Pe.id_pedido) AS quantidade_pedidos
FROM Participante P

INNER JOIN Pedido Pe
ON P.id_participante = Pe.id_participante

GROUP BY P.id_participante, P.nome;


-- CONSULTA 4
-- Objetivo: apresentar a soma e a média dos valores dos pedidos
-- realizados por cada participante.

SELECT P.nome, SUM(Pe.valor_total) AS valor_total_gasto, AVG(Pe.valor_total) AS media_valor_pedidos
FROM Participante P

INNER JOIN Pedido Pe
ON P.id_participante = Pe.id_participante

GROUP BY P.id_participante, P.nome;


-- CONSULTA 5
-- Objetivo: apresentar os pagamentos realizados em determinado período,
-- exibindo suas informações e calculando a taxa de serviço de cada pedido
-- por meio da Function fn_calcular_taxa_servico().

SELECT Pag.id_pagamento, Pe.id_pedido, Pag.data_hora_confirmacao, Pag.metodo_pagamento, Pag.valor_liquidado, fn_calcular_taxa_servico( Pe.valor_total) AS taxa_calculada
FROM Pagamento Pag

INNER JOIN Pedido Pe
ON Pag.id_pedido = Pe.id_pedido

WHERE Pag.data_hora_confirmacao >= '2026-11-22' AND Pag.data_hora_confirmacao < '2026-11-23'

ORDER BY Pag.data_hora_confirmacao;