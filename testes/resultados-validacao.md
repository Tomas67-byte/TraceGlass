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
