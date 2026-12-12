USE TraceGlass;
GO
SET NOCOUNT ON;

BEGIN TRY
    UPDATE dbo.LoteMateriaPrima SET data_rececao = '20240625'
    WHERE codigo = N'MP-PVB-240617-B';
    THROW 51120, N'A atualização deixou um consumo anterior à receção.', 1;
END TRY
BEGIN CATCH
    IF ERROR_NUMBER() <> 51020 THROW;
END CATCH;

BEGIN TRY
    UPDATE dbo.Expedicao SET data_expedicao = '20240601'
    WHERE referencia = N'EXP-2024-0178';
    THROW 51121, N'A atualização deixou uma expedição anterior à produção.', 1;
END TRY
BEGIN CATCH
    IF ERROR_NUMBER() <> 51021 THROW;
END CATCH;

BEGIN TRY
    DELETE le FROM dbo.LinhaExpedicao le
    JOIN dbo.Expedicao e ON e.id = le.expedicao_id
    WHERE e.referencia = N'EXP-2024-0178';
    THROW 51122, N'Foi possível remover a última linha da expedição.', 1;
END TRY
BEGIN CATCH
    IF ERROR_NUMBER() <> 51022 THROW;
END CATCH;

DECLARE @cliente int = (SELECT id FROM dbo.Cliente WHERE nome = N'AutoEuropa, SA');
DECLARE @lotes dbo.LotesExpedicao;

BEGIN TRY
    EXEC dbo.RegistarExpedicao @cliente, N'TESTE-SEM-LINHAS', '20240620', @lotes;
    THROW 51123, N'Foi possível registar uma expedição sem linhas.', 1;
END TRY
BEGIN CATCH
    IF ERROR_NUMBER() <> 51022 THROW;
END CATCH;

INSERT @lotes SELECT id FROM dbo.LoteProdutoFinal WHERE codigo = N'PA-PB-240619-04';

BEGIN TRY
    EXEC dbo.RegistarExpedicao @cliente, N'TESTE-DATA-INVALIDA', '20240601', @lotes;
    THROW 51124, N'Foi possível registar uma expedição anterior à produção.', 1;
END TRY
BEGIN CATCH
    IF ERROR_NUMBER() <> 51021 THROW;
END CATCH;

IF EXISTS (SELECT 1 FROM dbo.Expedicao WHERE referencia IN (N'TESTE-SEM-LINHAS', N'TESTE-DATA-INVALIDA'))
    THROW 51125, N'Um registo rejeitado deixou uma expedição na base de dados.', 1;

BEGIN TRY
    BEGIN TRANSACTION;
    EXEC dbo.RegistarExpedicao @cliente, N'TESTE-VALIDO', '20240620', @lotes;
    IF NOT EXISTS (
        SELECT 1 FROM dbo.Expedicao e
        JOIN dbo.LinhaExpedicao le ON le.expedicao_id = e.id
        JOIN dbo.LoteProdutoFinal pf ON pf.id = le.lote_produto_final_id
        WHERE e.referencia = N'TESTE-VALIDO' AND pf.codigo = N'PA-PB-240619-04'
    )
        THROW 51126, N'O registo válido não criou o cabeçalho e a linha.', 1;
    ROLLBACK TRANSACTION;
END TRY
BEGIN CATCH
    IF XACT_STATE() <> 0 ROLLBACK TRANSACTION;
    THROW;
END CATCH;

PRINT N'Todos os testes das regras de integridade passaram.';
