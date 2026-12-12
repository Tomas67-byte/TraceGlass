# Base de dados TraceGlass

Scripts T-SQL para SQL Server, baseados no [modelo entidade–relação](../diagramas/entidade-relacao.md). No SQL Server Management Studio (SSMS), ligar a uma instância com permissões para criar a base `TraceGlass` e executar por ordem:

1. [01_criar_base.sql](01_criar_base.sql) — cria a base e as oito tabelas com chaves, restrições e índices. Executar numa base nova, sem as tabelas deste projeto.
2. [02_dados_demonstracao.sql](02_dados_demonstracao.sql) — carrega o cenário fictício. Executar uma vez, depois do esquema.
3. [03_rastreabilidade.sql](03_rastreabilidade.sql) — cria ou atualiza os dois procedimentos de consulta.
4. [04_testes.sql](04_testes.sql) — verifica os resultados esperados e lança um erro SQL se algum teste falhar. Foi preparado para os dados de demonstração iniciais.

## Demonstração

```sql
USE TraceGlass;
GO
EXEC dbo.RastrearParaFrente @codigo = N'MP-PVB-240617-B';
EXEC dbo.RastrearParaTras @codigo = N'PA-PB-240618-01';
```

O resultado esperado para o lote PVB inclui `PA-PB-240618-01` (AutoEuropa), `PA-VG-240619-02` (BMW) e `PA-PB-240619-04` («Sem expedições registadas»). Os dois primeiros têm registos de expedição associados. A existência de um registo de expedição não confirma que o cliente já recebeu o produto.

O cenário reproduz os códigos principais do [protótipo](../prototipo/README.md). As quantidades de consumo são ilustrativas. Cada procedimento pesquisa uma categoria específica de lote, permitindo a unicidade do código dentro da categoria. As regras cronológicas e a existência de linhas em cada expedição são verificadas no script de testes dos dados de demonstração.

A sintaxe dos quatro scripts foi validada com o analisador T-SQL do SSMS. A execução no servidor está por confirmar.
