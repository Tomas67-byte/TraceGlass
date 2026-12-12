USE TraceGlass;
GO
SET NOCOUNT ON;

DECLARE @frente TABLE (
    estado nvarchar(40), materia nvarchar(40), lote_final nvarchar(40),
    expedicao nvarchar(40), cliente nvarchar(150), data_expedicao date
);

INSERT @frente EXEC dbo.RastrearParaFrente N'MP-PVB-240617-B';
IF (SELECT COUNT(*) FROM @frente) <> 3
   OR NOT EXISTS (SELECT 1 FROM @frente WHERE lote_final = N'PA-PB-240618-01' AND cliente = N'AutoEuropa, SA')
   OR NOT EXISTS (SELECT 1 FROM @frente WHERE lote_final = N'PA-VG-240619-02' AND cliente = N'BMW Group München')
   OR NOT EXISTS (
       SELECT 1 FROM @frente WHERE lote_final = N'PA-PB-240619-04'
           AND estado = N'Sem expedições registadas' AND expedicao IS NULL AND cliente IS NULL
   )
    THROW 51001, N'Falhou a rastreabilidade para a frente do lote PVB.', 1;

DELETE FROM @frente;
INSERT @frente EXEC dbo.RastrearParaFrente N'MP-VID-240620-C';
IF (SELECT COUNT(*) FROM @frente) <> 1
   OR NOT EXISTS (SELECT 1 FROM @frente WHERE estado = N'Sem consumos registados' AND lote_final IS NULL)
    THROW 51002, N'Falhou o cenário de lote sem consumos.', 1;

DELETE FROM @frente;
INSERT @frente EXEC dbo.RastrearParaFrente N'MP-INEXISTENTE-999';
IF (SELECT COUNT(*) FROM @frente) <> 1
   OR NOT EXISTS (SELECT 1 FROM @frente WHERE estado = N'Lote não encontrado')
    THROW 51003, N'Falhou o cenário de código inexistente.', 1;

DECLARE @tras TABLE (
    estado nvarchar(40), lote_final nvarchar(40), operacao nvarchar(40),
    materia nvarchar(40), fornecedor nvarchar(150), quantidade decimal(12,3)
);

INSERT @tras EXEC dbo.RastrearParaTras N'PA-PB-240618-01';
IF (SELECT COUNT(*) FROM @tras) <> 3
   OR EXISTS (SELECT 1 FROM @tras WHERE operacao <> N'OP-2024-0642' OR operacao IS NULL)
   OR NOT EXISTS (SELECT 1 FROM @tras WHERE materia = N'MP-VID-240618-A' AND fornecedor = N'Saint-Gobain Sekurit Portugal')
   OR NOT EXISTS (SELECT 1 FROM @tras WHERE materia = N'MP-PVB-240617-B' AND fornecedor = N'Kuraray Europe GmbH')
   OR NOT EXISTS (SELECT 1 FROM @tras WHERE materia = N'MP-CER-240614-C' AND fornecedor = N'ChemGlass Ibérica')
    THROW 51004, N'Falhou a rastreabilidade para trás do lote de para-brisas.', 1;

DELETE FROM @tras;
INSERT @tras EXEC dbo.RastrearParaTras N'MP-PVB-240617-B';
IF (SELECT COUNT(*) FROM @tras) <> 1
   OR NOT EXISTS (SELECT 1 FROM @tras WHERE estado = N'Lote não encontrado')
    THROW 51005, N'Falhou a pesquisa de um código da categoria errada.', 1;

IF EXISTS (
    SELECT 1 FROM dbo.ConsumoMateriaPrima c
    JOIN dbo.LoteMateriaPrima mp ON mp.id = c.lote_materia_prima_id
    JOIN dbo.OperacaoProducao op ON op.id = c.operacao_id
    WHERE op.data_operacao < mp.data_rececao
) OR EXISTS (
    SELECT 1 FROM dbo.LinhaExpedicao le
    JOIN dbo.Expedicao e ON e.id = le.expedicao_id
    JOIN dbo.OperacaoProducao op ON op.lote_produto_final_id = le.lote_produto_final_id
    WHERE e.data_expedicao < op.data_operacao
)
    THROW 51006, N'As datas do cenário de demonstração são incompatíveis.', 1;

IF EXISTS (
    SELECT 1 FROM dbo.Expedicao e
    WHERE NOT EXISTS (SELECT 1 FROM dbo.LinhaExpedicao le WHERE le.expedicao_id = e.id)
)
    THROW 51007, N'Existe uma expedição sem linhas.', 1;

PRINT N'Todos os testes de rastreabilidade e integridade dos dados de demonstração passaram.';
