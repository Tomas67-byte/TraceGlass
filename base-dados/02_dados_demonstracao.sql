USE TraceGlass;
GO
SET XACT_ABORT ON;

BEGIN TRANSACTION;

INSERT dbo.Fornecedor (nome)
VALUES (N'Saint-Gobain Sekurit Portugal'), (N'Kuraray Europe GmbH'), (N'ChemGlass Ibérica');

INSERT dbo.LoteMateriaPrima (codigo, fornecedor_id, tipo_material, quantidade_recebida, data_rececao)
SELECT v.codigo, f.id, v.material, v.quantidade, v.rececao
FROM (VALUES
    (N'MP-VID-240618-A', N'Saint-Gobain Sekurit Portugal', N'Vidro float', 3000, '20240618'),
    (N'MP-PVB-240617-B', N'Kuraray Europe GmbH', N'Película PVB', 1500, '20240617'),
    (N'MP-CER-240614-C', N'ChemGlass Ibérica', N'Tinta cerâmica', 100, '20240614'),
    (N'MP-VID-240620-C', N'Saint-Gobain Sekurit Portugal', N'Vidro float', 500, '20240620')
) v(codigo, fornecedor, material, quantidade, rececao)
JOIN dbo.Fornecedor f ON f.nome = v.fornecedor;

INSERT dbo.LoteProdutoFinal (codigo)
VALUES (N'PA-PB-240618-01'), (N'PA-VG-240619-02'), (N'PA-PB-240619-04');

INSERT dbo.OperacaoProducao (lote_produto_final_id, referencia, data_operacao, tipo_operacao)
SELECT pf.id, v.referencia, v.data_operacao, v.tipo
FROM (VALUES
    (N'PA-PB-240618-01', N'OP-2024-0642', '20240618', N'Fabrico de para-brisas laminado'),
    (N'PA-VG-240619-02', N'OP-2024-0638', '20240619', N'Fabrico de vigia laminado'),
    (N'PA-PB-240619-04', N'OP-DEMO-0004', '20240619', N'Fabrico de para-brisas laminado')
) v(codigo, referencia, data_operacao, tipo)
JOIN dbo.LoteProdutoFinal pf ON pf.codigo = v.codigo;

INSERT dbo.ConsumoMateriaPrima (operacao_id, lote_materia_prima_id, quantidade)
SELECT op.id, mp.id, v.quantidade
FROM (VALUES
    (N'OP-2024-0642', N'MP-VID-240618-A', 580),
    (N'OP-2024-0642', N'MP-PVB-240617-B', 580),
    (N'OP-2024-0642', N'MP-CER-240614-C', 12),
    (N'OP-2024-0638', N'MP-VID-240618-A', 410),
    (N'OP-2024-0638', N'MP-PVB-240617-B', 410),
    (N'OP-DEMO-0004', N'MP-VID-240618-A', 175),
    (N'OP-DEMO-0004', N'MP-PVB-240617-B', 175)
) v(operacao, materia, quantidade)
JOIN dbo.OperacaoProducao op ON op.referencia = v.operacao
JOIN dbo.LoteMateriaPrima mp ON mp.codigo = v.materia;

INSERT dbo.Cliente (nome) VALUES (N'AutoEuropa, SA'), (N'BMW Group München');

INSERT dbo.Expedicao (cliente_id, referencia, data_expedicao)
SELECT c.id, v.referencia, v.data_expedicao
FROM (VALUES
    (N'AutoEuropa, SA', N'EXP-2024-0178', '20240619'),
    (N'BMW Group München', N'EXP-2024-0169', '20240620')
) v(cliente, referencia, data_expedicao)
JOIN dbo.Cliente c ON c.nome = v.cliente;

INSERT dbo.LinhaExpedicao (expedicao_id, lote_produto_final_id)
SELECT e.id, pf.id
FROM (VALUES
    (N'EXP-2024-0178', N'PA-PB-240618-01'),
    (N'EXP-2024-0169', N'PA-VG-240619-02')
) v(expedicao, lote)
JOIN dbo.Expedicao e ON e.referencia = v.expedicao
JOIN dbo.LoteProdutoFinal pf ON pf.codigo = v.lote;

COMMIT;
