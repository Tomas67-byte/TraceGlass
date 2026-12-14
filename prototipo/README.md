# Protótipo TraceGlass

[Abrir o protótipo no Figma Make](https://www.figma.com/make/TZPYu24lISeZ0h85Kg7aac/Rastreabilidade-de-Lotes)

Versão de referência no Figma Make: `3398182`. A pré-visualização está no projeto Figma e pode exigir acesso ao ficheiro.

## Demonstração

1. No painel, selecionar **Analisar impacto**. A consulta de `MP-PVB-240617-B` mostra os lotes acabados associados, incluindo `PA-PB-240619-04`, sem expedição. A ordem `OP-2024-0638` está datada de 19/06/2024, após a receção do PVB em 17/06/2024.
2. Em **Rastreabilidade**, escolher **Produto final** e pesquisar `PA-PB-240618-01`. A consulta regressiva apresenta a ordem de fabrico, os lotes de vidro, PVB e tinta e os fornecedores.
3. Pesquisar esse mesmo código em **Matéria-prima**. O protótipo apresenta «Nenhum registo encontrado».
4. Na categoria **Matéria-prima**, pesquisar `MP-VID-240620-C`. O protótipo apresenta «Sem consumos registados».

## Estado da validação

- **RF11** — pesquisa por categoria e código verificada na pré-visualização.
- **RF12** — indicador «Sem expedição» observado no painel.
- **RF06** — botões de registo de clientes e expedições presentes. O formulário de expedição abriu. Foi registado um cliente fictício e criada a expedição `EXP-2024-0179`; após recarregar, ambos os registos persistiram. A rastreabilidade de `PA-LT-240619-03` mostrou a expedição com uma unidade e o estado «Preparação».
- O Figma Make reportou a compilação e a verificação de tipos com sucesso.

Os dados e as relações são de demonstração. Os códigos acima devem servir de referência para alinhar os exemplos do relatório e os testes SQL.

## Trabalho futuro

A validação desta versão do Figma não abrange o registo de inspeções e calibrações. Os [três testes propostos](../testes/resultados-validacao.md#testes-propostos) na secção 6.3 do relatório ficam por executar.
