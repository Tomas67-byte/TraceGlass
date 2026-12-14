# Resultados dos testes do TraceGlass

Validação em 12 de dezembro de 2026.

| Verificação | Ambiente | Resultado |
|---|---|---|
| Instalação da base, carga dos dados e criação dos procedimentos | SQL Server Express, via SSMS | Scripts 01–03 executados com sucesso. |
| Consultas para a frente e para trás, código inexistente, categoria incorreta, ausência de consumos e ausência de expedição | SQL Server Express, via SSMS | Todas as verificações de `04_testes.sql` passaram. |
| Instalação dos controlos de integridade | SQL Server Express, via SSMS | `05_integridade.sql` executado com sucesso. |
| Rejeição de datas inválidas, remoção da última linha e expedição vazia. Validação da transação num registo válido. | SQL Server Express, via SSMS | Todas as verificações de `06_testes_integridade.sql` passaram. O registo válido utilizado pelo teste foi revertido. |
| Pesquisa por categoria, consulta reversa e lote sem consumos | Pré-visualização do Figma Make, versão `3398182` | Estados e resultados verificados. |
| Criação de cliente e expedição, persistência após recarregar e consulta do destino | Pré-visualização do Figma Make, versão `3398182` | A expedição `EXP-2024-0179` manteve-se disponível e apareceu na rastreabilidade de `PA-LT-240619-03`, com uma unidade e o estado «Preparação». |

A expedição de teste do Figma ficou no armazenamento local do navegador usado na validação. Essa expedição é distinta dos dados de demonstração iniciais do SQL.

## Testes propostos

**Estado em 14 de dezembro de 2026 — por executar.** A secção 6.3 do relatório propõe três testes para uma versão futura do TraceGlass. Os testes incidem sobre o registo e a consulta de informação. Não foram realizados ensaios físicos nem calibrações.

| Caso | Ação com dados fictícios | Resultado esperado |
|---|---|---|
| TQ01 — Inspeção do vidro | Registar uma inspeção visual no lote de produto acabado `PA-PB-240618-01` e voltar a abrir a ficha do lote. | A ficha apresenta o tipo de inspeção, a data, o responsável e o resultado. |
| TQ02 — Calibração, quando aplicável | Associar um registo de calibração ao vidro ou à intervenção correspondente e consultar o respetivo histórico. | O registo identifica a data, o responsável, a referência do equipamento ou sistema e o resultado. |
| TQ03 — Não conformidade | Registar uma não conformidade no lote de película `MP-PVB-240617-B` e consultar os produtos e as expedições associados. | A consulta identifica os três lotes potencialmente afetados e as expedições dos dois já expedidos. O lote `PA-PB-240619-04` continua visível com a indicação «Sem expedição». |

A consulta de rastreabilidade do exemplo PVB já foi verificada. Em TQ03 fica por testar o percurso completo a partir do registo de uma não conformidade.
