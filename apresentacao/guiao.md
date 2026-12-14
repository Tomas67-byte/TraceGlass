# Guião de apresentação — cerca de cinco minutos

Abrir o [relatório Word](../relatorio/TraceGlass.docx) na secção 5.3. As figuras são o apoio visual da apresentação. O [protótipo](../prototipo/README.md) fica disponível para exploração posterior.

| Tempo aproximado | O que explicar |
|---|---|
| 0:00–0:45 | **Problema.** Explicar por que é importante saber onde foi utilizado um lote de matéria-prima e quais os produtos e destinos associados. |
| 0:45–2:00 | **Organização do TraceGlass.** Usar as figuras do painel, dos lotes recebidos, da produção e dos produtos acabados. Mostrar de onde vêm os dados e como se ligam. |
| 2:00–3:30 | **Cenário PVB.** Na Figura 9, explicar como um lote de PVB fica ligado às ordens, aos lotes de produto acabado e às expedições. À frente, o sistema identifica lotes e destinos. Para trás, identifica materiais e fornecedores. O lote `PA-PB-240619-04` aparece entre os produtos afetados mesmo sem expedição. |
| 3:30–4:20 | **Implementação e testes.** Referir as oito tabelas e os dois procedimentos de rastreabilidade. Os testes SQL passaram e o registo de cliente e expedição persistiu no Figma após recarregar. |
| 4:20–5:00 | **Conclusão.** Com a secção 6.3 aberta, explicar o próximo passo. Testar o registo de inspeções e de calibrações, quando aplicáveis, e a identificação dos lotes afetados por uma não conformidade. Os três cenários estão por executar. |

Para perguntas, consultar os [resultados dos testes](../testes/resultados-validacao.md) ou o [exemplo de consultas SQL](../base-dados/README.md#demonstração).
