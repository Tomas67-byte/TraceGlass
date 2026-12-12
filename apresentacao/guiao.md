# Guião de apresentação do TraceGlass

## Problema e objetivo

Explicar como uma anomalia num lote recebido pode afetar vários produtos finais. O TraceGlass permite identificar fornecedores, lotes finais e destinos a partir das relações entre receção, consumo, produção e expedição.

## Demonstração no Figma

1. Abrir o painel e selecionar **Analisar impacto** no alerta do PVB.
2. Mostrar `MP-PVB-240617-B` a chegar a três lotes finais. Destacar `PA-PB-240619-04`, que tem impacto identificado e ainda não tem expedição.
3. Escolher **Produto final** e pesquisar `PA-PB-240618-01`. Mostrar a ordem `OP-2024-0642`, os três lotes de matérias-primas e os respetivos fornecedores.
4. Se houver tempo, mostrar a expedição fictícia de teste no navegador em que foi criada. O estado «Preparação» é diferente de uma entrega concluída.

## Demonstração no SSMS

```sql
USE TraceGlass;
GO
EXEC dbo.RastrearParaFrente @codigo = N'MP-PVB-240617-B';
EXEC dbo.RastrearParaTras @codigo = N'PA-PB-240618-01';
```

Na consulta para a frente, mostrar os lotes ligados à AutoEuropa e à BMW, e o lote sem expedição. Explicar que o SQL confirma a existência do registo de expedição, enquanto o Figma mostra o estado logístico. Remeter para os [resultados dos testes](../testes/resultados-validacao.md).

## Conclusão

Relacionar a demonstração com o objetivo do trabalho. O modelo mantém a origem e o destino consultáveis nos dois sentidos. O Figma usa armazenamento local e a base SQL foi validada separadamente.
