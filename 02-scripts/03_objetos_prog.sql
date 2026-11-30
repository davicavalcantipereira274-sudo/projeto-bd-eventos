CREATE VIEW vw_eventos_organizador_local AS
SELECT E.titulo, E.data_inicio, E.data_fim, O.nome nome_organizador, L.capacidade, L.endereco, L.cidade, L.bairro, L.estado
FROM Eventos E

INNER JOIN Organizador O 
ON O.id_organizador = E.id_organizador

INNER JOIN Local L
ON L.id_local = E.id_local;


CREATE VIEW vw_pedidos_participantes AS 
SELECT Pe.id_pedido, Pe.status, Pe.valor_total, Pe.taxa_servico, P.nome
FROM Pedido Pe

INNER JOIN Participante P 
ON P.id_participante = Pe.id_participante;


DELIMITER //

CREATE FUNCTION fn_calcular_taxa_servico( p_valor_total DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN

DECLARE valor_taxa DECIMAL(10,2);

SET  valor_taxa = p_valor_total * 0.10;

RETURN valor_taxa;

END //

DELIMITER ;


DELIMITER //

CREATE FUNCTION fn_calcular_valor_com_taxa(p_valor_total DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN

DECLARE v_valor_final DECIMAL(10,2);
DECLARE v_valor_taxa DECIMAL(10,2);

SET v_valor_taxa = fn_calcular_taxa_servico( p_valor_total);
SET v_valor_final = p_valor_total + v_valor_taxa;

RETURN v_valor_final;

END//

DELIMITER ;


DELIMITER //

CREATE PROCEDURE sp_listar_eventos()
BEGIN 

SELECT E.id_evento, E.titulo, E.data_inicio, E.data_fim
FROM Eventos E;

END//

DELIMITER ;


DELIMITER //

CREATE PROCEDURE sp_listar_pedidos_participante (P_id_participante INT )
BEGIN 

SELECT Pe.id_pedido, P.nome, Pe.status, Pe.valor_total, Pe.taxa_servico
FROM Pedido Pe 

INNER JOIN Participante P 
ON P.id_participante = Pe.id_participante

WHERE P.id_participante = P_id_participante;

END//

DELIMITER ;


DELIMITER //

CREATE TRIGGER trg_registrar_alteracao_preco
AFTER UPDATE ON Lote
FOR EACH ROW
BEGIN

    IF OLD.preco_unitario <> NEW.preco_unitario THEN

        INSERT INTO Log_alteracao_preco (
            id_log_alteracao_preco,
            id_lote,
            usuario_responsavel,
            data_hora_alteracao,
            valor_antigo,
            valor_novo
        )

        VALUES (
            (SELECT COALESCE(MAX(id_log_alteracao_preco), 0) + 1
             FROM Log_alteracao_preco),
            OLD.id_lote,
            CURRENT_USER(),
            NOW(),
            OLD.preco_unitario,
            NEW.preco_unitario
        );

    END IF;

END //

DELIMITER ;


DELIMITER //

CREATE TRIGGER trg_atualizar_estoque
AFTER INSERT ON Item_pedido
FOR EACH ROW
BEGIN

    UPDATE Lote
    SET quantidade_disponivel = quantidade_disponivel - NEW.quantidade
    WHERE id_lote = NEW.id_lote;

END //

DELIMITER ;