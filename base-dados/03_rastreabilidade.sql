USE TraceGlass;
GO

CREATE OR ALTER PROCEDURE dbo.RastrearParaTras
    @codigo nvarchar(40)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        CASE
            WHEN pf.id IS NULL THEN N'Lote não encontrado'
            WHEN mp.id IS NULL THEN N'Sem consumos registados'
            ELSE N'Consumo registado'
        END AS estado,
        pf.codigo AS lote_final,
        op.referencia AS operacao,
        mp.codigo AS lote_materia_prima,
        f.nome AS fornecedor,
        c.quantidade
    FROM (VALUES (@codigo)) pedido(codigo)
    LEFT JOIN dbo.LoteProdutoFinal pf ON pf.codigo = pedido.codigo
    LEFT JOIN (
        dbo.OperacaoProducao op
        INNER JOIN dbo.ConsumoMateriaPrima c ON c.operacao_id = op.id
        INNER JOIN dbo.LoteMateriaPrima mp ON mp.id = c.lote_materia_prima_id
        INNER JOIN dbo.Fornecedor f ON f.id = mp.fornecedor_id
    ) ON op.lote_produto_final_id = pf.id
    ORDER BY op.referencia, mp.codigo;
END;
GO

CREATE OR ALTER PROCEDURE dbo.RastrearParaFrente
    @codigo nvarchar(40)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        CASE
            WHEN mp.id IS NULL THEN N'Lote não encontrado'
            WHEN pf.id IS NULL THEN N'Sem consumos registados'
            WHEN e.id IS NULL THEN N'Sem expedições registadas'
            ELSE N'Expedição registada'
        END AS estado,
        mp.codigo AS lote_materia_prima,
        pf.codigo AS lote_final,
        e.referencia AS expedicao,
        cl.nome AS cliente,
        e.data_expedicao
    FROM (VALUES (@codigo)) pedido(codigo)
    LEFT JOIN dbo.LoteMateriaPrima mp ON mp.codigo = pedido.codigo
    OUTER APPLY (
        SELECT DISTINCT op.lote_produto_final_id
        FROM dbo.ConsumoMateriaPrima c
        JOIN dbo.OperacaoProducao op ON op.id = c.operacao_id
        WHERE c.lote_materia_prima_id = mp.id
    ) destino
    LEFT JOIN dbo.LoteProdutoFinal pf ON pf.id = destino.lote_produto_final_id
    LEFT JOIN dbo.LinhaExpedicao le ON le.lote_produto_final_id = pf.id
    LEFT JOIN dbo.Expedicao e ON e.id = le.expedicao_id
    LEFT JOIN dbo.Cliente cl ON cl.id = e.cliente_id
    ORDER BY pf.codigo, e.referencia;
END;
GO
