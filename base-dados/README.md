# Base de dados TraceGlass

Scripts T-SQL para SQL Server, baseados no [modelo entidade–relação](../diagramas/entidade-relacao.md). No SQL Server Management Studio (SSMS), ligar a uma instância com permissões para criar a base `TraceGlass` e executar por ordem:

1. [01_criar_base.sql](01_criar_base.sql) — cria a base e as oito tabelas com chaves, restrições e índices. Executar numa base nova, sem as tabelas deste projeto.
2. [02_dados_demonstracao.sql](02_dados_demonstracao.sql) — carrega o cenário fictício. Executar uma vez, depois do esquema.
3. [03_rastreabilidade.sql](03_rastreabilidade.sql) — cria ou atualiza os dois procedimentos de consulta.
4. [04_testes.sql](04_testes.sql) — verifica os resultados esperados e lança um erro SQL se algum teste falhar. Foi preparado para os dados de demonstração iniciais.

5. [05_integridade.sql](05_integridade.sql) — instala as regras de integridade e o procedimento transacional de registo de expedições. Numa base existente, executar depois de instalar os procedimentos de rastreabilidade.
6. [06_testes_integridade.sql](06_testes_integridade.sql) — verifica se a base rejeita datas inválidas, eliminações da última linha e expedições vazias. Executar com os dados de demonstração e sem transação aberta.

## Demonstração

```sql
USE TraceGlass;
GO
EXEC dbo.RastrearParaFrente @codigo = N'MP-PVB-240617-B';
EXEC dbo.RastrearParaTras @codigo = N'PA-PB-240618-01';
```

O resultado esperado para o lote PVB inclui `PA-PB-240618-01` (AutoEuropa), `PA-VG-240619-02` (BMW) e `PA-PB-240619-04` («Sem expedições registadas»). Os dois primeiros têm registos de expedição associados. A existência de um registo de expedição não confirma que o cliente já recebeu o produto.

O cenário reproduz os códigos principais do [protótipo](../prototipo/README.md). As quantidades de consumo são ilustrativas. Cada procedimento pesquisa uma categoria específica de lote, permitindo a unicidade do código dentro da categoria. A migração protege a cronologia através de triggers. Para o fluxo normal de escrita de expedições, atribuir o papel `TraceGlassOperador` ao utilizador da aplicação. Esse papel regista a expedição e os lotes, numa só transação, através de `dbo.RegistarExpedicao`, com o parâmetro `dbo.LotesExpedicao`. Contas administrativas podem inserir diretamente o cabeçalho, pelo que devem usar o procedimento para evitar expedições vazias.

A sintaxe dos seis scripts foi validada com o analisador T-SQL do SSMS. Os seis scripts foram executados com sucesso no SQL Server Express através do SSMS em 12 de dezembro de 2026. Consultar os [resultados da validação](../testes/resultados-validacao.md).

## Trabalho futuro

Os seis scripts SQL não incluem o registo de inspeções e calibrações. Os [três testes propostos](../testes/resultados-validacao.md#testes-propostos) na secção 6.3 do relatório ficam por executar.
