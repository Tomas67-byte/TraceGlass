USE master;
GO
IF DB_ID(N'TraceGlass') IS NULL
    EXEC(N'CREATE DATABASE TraceGlass');
GO
USE TraceGlass;
GO
SET XACT_ABORT ON;

BEGIN TRANSACTION;

CREATE TABLE dbo.Fornecedor (
    id int IDENTITY PRIMARY KEY,
    nome nvarchar(150) NOT NULL
);

CREATE TABLE dbo.LoteMateriaPrima (
    id int IDENTITY PRIMARY KEY,
    codigo nvarchar(40) NOT NULL UNIQUE,
    fornecedor_id int NOT NULL REFERENCES dbo.Fornecedor(id),
    tipo_material nvarchar(100) NOT NULL,
    quantidade_recebida decimal(12,3) NOT NULL CHECK (quantidade_recebida > 0),
    data_rececao date NOT NULL
);

CREATE TABLE dbo.LoteProdutoFinal (
    id int IDENTITY PRIMARY KEY,
    codigo nvarchar(40) NOT NULL UNIQUE
);

CREATE TABLE dbo.OperacaoProducao (
    id int IDENTITY PRIMARY KEY,
    lote_produto_final_id int NOT NULL REFERENCES dbo.LoteProdutoFinal(id),
    referencia nvarchar(40) NOT NULL UNIQUE,
    data_operacao date NOT NULL,
    tipo_operacao nvarchar(120) NOT NULL
);

CREATE TABLE dbo.ConsumoMateriaPrima (
    operacao_id int NOT NULL REFERENCES dbo.OperacaoProducao(id),
    lote_materia_prima_id int NOT NULL REFERENCES dbo.LoteMateriaPrima(id),
    quantidade decimal(12,3) NOT NULL CHECK (quantidade > 0),
    PRIMARY KEY (operacao_id, lote_materia_prima_id)
);

CREATE TABLE dbo.Cliente (
    id int IDENTITY PRIMARY KEY,
    nome nvarchar(150) NOT NULL
);

CREATE TABLE dbo.Expedicao (
    id int IDENTITY PRIMARY KEY,
    cliente_id int NOT NULL REFERENCES dbo.Cliente(id),
    referencia nvarchar(40) NOT NULL UNIQUE,
    data_expedicao date NOT NULL
);

CREATE TABLE dbo.LinhaExpedicao (
    expedicao_id int NOT NULL REFERENCES dbo.Expedicao(id),
    lote_produto_final_id int NOT NULL REFERENCES dbo.LoteProdutoFinal(id),
    PRIMARY KEY (expedicao_id, lote_produto_final_id)
);

CREATE INDEX IX_Operacao_LoteFinal ON dbo.OperacaoProducao(lote_produto_final_id);
CREATE INDEX IX_Consumo_LoteMateriaPrima ON dbo.ConsumoMateriaPrima(lote_materia_prima_id);
CREATE INDEX IX_LinhaExpedicao_LoteFinal ON dbo.LinhaExpedicao(lote_produto_final_id);

COMMIT;
