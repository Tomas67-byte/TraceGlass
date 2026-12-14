# Texto para a apresentação do TraceGlass

## 0:00–0:45 — O problema

O meu projeto chama-se TraceGlass e foi pensado para uma fábrica fictícia de vidros automóveis. Se descobrirmos um defeito num lote de matéria-prima, precisamos de saber em que produtos foi usado e quais têm uma expedição associada. Também podemos fazer o caminho inverso e descobrir que materiais e fornecedores estão associados a um produto acabado.

## 0:45–1:45 — Organização do sistema

**Mostrar as Figuras 4, 6 e 7 do relatório.** O painel reúne os indicadores e alertas. Na área de matérias-primas vemos o que chegou, de que fornecedor veio e qual é o estado do lote. Cada ordem de produção fica ligada aos lotes de matéria-prima que foram utilizados. Essa ligação permite chegar ao produto acabado e à expedição.

## 1:45–3:20 — O caso da película PVB

**Mostrar a Figura 9.** Neste exemplo, foi detetado um problema num lote de película PVB, usada no fabrico de para-brisas laminados. O sistema identifica três lotes finais potencialmente afetados. Dois têm expedição registada. O lote `PA-PB-240619-04` ainda não tem expedição e aparece na consulta. No sentido inverso, partimos de um lote de para-brisas para identificar a ordem de fabrico, os materiais e os fornecedores.

## 3:20–4:20 — Implementação e testes

A base SQL Server tem oito tabelas e dois procedimentos de rastreabilidade. Foram testados lotes inexistentes, lotes sem consumos e lotes sem expedição, assim como a rejeição de datas incoerentes e expedições sem lotes. No Figma, testei o registo de um cliente e de uma expedição e verifiquei que ambos continuavam disponíveis depois de recarregar a página.

## 4:20–5:00 — Fecho

O TraceGlass permite identificar a origem dos materiais e os produtos e destinos associados a um lote. O protótipo usa dados fictícios e a base SQL foi validada separadamente. Na secção 6.3 propus três testes para uma versão futura. Quero verificar se conseguimos consultar a inspeção de um lote, ver o resultado de uma calibração quando se aplica e, perante uma não conformidade, identificar os lotes e as expedições afetados. Estes testes ainda não foram realizados.

**Se perguntarem pela entrevista:** Estava prevista, mas não foi realizada. O trabalho usou um cenário industrial fictício e os percursos foram validados com dados de demonstração.
