USE TraceGlass;
GO

CREATE OR ALTER PROCEDURE dbo.ValidarIntegridadeRastreabilidade
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM dbo.ConsumoMateriaPrima c WITH (HOLDLOCK)
        JOIN dbo.OperacaoProducao op WITH (HOLDLOCK) ON op.id = c.operacao_id
        JOIN dbo.LoteMateriaPrima mp WITH (HOLDLOCK) ON mp.id = c.lote_materia_prima_id
        WHERE op.data_operacao < mp.data_rececao
    )
        THROW 51020, N'A operação não pode consumir um lote antes da sua receção.', 1;

    IF EXISTS (
        SELECT 1
        FROM dbo.LinhaExpedicao le WITH (HOLDLOCK)
        JOIN dbo.Expedicao e WITH (HOLDLOCK) ON e.id = le.expedicao_id
        JOIN dbo.OperacaoProducao op WITH (HOLDLOCK) ON op.lote_produto_final_id = le.lote_produto_final_id
        WHERE e.data_expedicao < op.data_operacao
    )
        THROW 51021, N'A expedição não pode ocorrer antes de uma operação do lote final.', 1;
END;
GO

CREATE OR ALTER TRIGGER dbo.TR_ConsumoMateriaPrima_ValidarDatas
ON dbo.ConsumoMateriaPrima AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    EXEC dbo.ValidarIntegridadeRastreabilidade;
END;
GO

CREATE OR ALTER TRIGGER dbo.TR_LoteMateriaPrima_ValidarDatas
ON dbo.LoteMateriaPrima AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    IF UPDATE(data_rececao)
        EXEC dbo.ValidarIntegridadeRastreabilidade;
END;
GO

CREATE OR ALTER TRIGGER dbo.TR_OperacaoProducao_ValidarDatas
ON dbo.OperacaoProducao AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    EXEC dbo.ValidarIntegridadeRastreabilidade;
END;
GO

CREATE OR ALTER TRIGGER dbo.TR_Expedicao_ValidarDatas
ON dbo.Expedicao AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    IF UPDATE(data_expedicao)
        EXEC dbo.ValidarIntegridadeRastreabilidade;
END;
GO

CREATE OR ALTER TRIGGER dbo.TR_LinhaExpedicao_Validar
ON dbo.LinhaExpedicao AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM deleted d
        JOIN dbo.Expedicao e WITH (HOLDLOCK) ON e.id = d.expedicao_id
        WHERE NOT EXISTS (
            SELECT 1 FROM dbo.LinhaExpedicao le WITH (HOLDLOCK)
            WHERE le.expedicao_id = e.id
        )
    )
        THROW 51022, N'Uma expedição deve manter pelo menos um lote final.', 1;

    EXEC dbo.ValidarIntegridadeRastreabilidade;
END;
GO

IF TYPE_ID(N'dbo.LotesExpedicao') IS NULL
    EXEC(N'CREATE TYPE dbo.LotesExpedicao AS TABLE (lote_produto_final_id int NOT NULL PRIMARY KEY)');
GO

CREATE OR ALTER PROCEDURE dbo.RegistarExpedicao
    @cliente_id int,
    @referencia nvarchar(40),
    @data_expedicao date,
    @lotes dbo.LotesExpedicao READONLY
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    IF NOT EXISTS (SELECT 1 FROM @lotes)
        THROW 51022, N'Indica pelo menos um lote final para a expedição.', 1;

    BEGIN TRY
        BEGIN TRANSACTION;

        INSERT dbo.Expedicao (cliente_id, referencia, data_expedicao)
        VALUES (@cliente_id, @referencia, @data_expedicao);

        DECLARE @expedicao_id int = CONVERT(int, SCOPE_IDENTITY());

        INSERT dbo.LinhaExpedicao (expedicao_id, lote_produto_final_id)
        SELECT @expedicao_id, lote_produto_final_id FROM @lotes;

        COMMIT TRANSACTION;
        SELECT @expedicao_id AS expedicao_id;
    END TRY
    BEGIN CATCH
        IF XACT_STATE() <> 0
            ROLLBACK TRANSACTION;
        THROW;
    END CATCH;
END;
GO

IF DATABASE_PRINCIPAL_ID(N'TraceGlassOperador') IS NULL
    CREATE ROLE TraceGlassOperador;
GO
DENY INSERT, UPDATE, DELETE ON OBJECT::dbo.Expedicao TO TraceGlassOperador;
DENY INSERT, UPDATE, DELETE ON OBJECT::dbo.LinhaExpedicao TO TraceGlassOperador;
GRANT EXECUTE ON OBJECT::dbo.RegistarExpedicao TO TraceGlassOperador;
GRANT EXECUTE, REFERENCES ON TYPE::dbo.LotesExpedicao TO TraceGlassOperador;
GRANT EXECUTE ON OBJECT::dbo.RastrearParaFrente TO TraceGlassOperador;
GRANT EXECUTE ON OBJECT::dbo.RastrearParaTras TO TraceGlassOperador;
GO

EXEC dbo.ValidarIntegridadeRastreabilidade;

IF EXISTS (
    SELECT 1 FROM dbo.Expedicao e
    WHERE NOT EXISTS (SELECT 1 FROM dbo.LinhaExpedicao le WHERE le.expedicao_id = e.id)
)
    THROW 51023, N'Existe uma expedição anterior sem linhas. Corrige os dados antes de utilizar o novo procedimento.', 1;
