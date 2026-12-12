# Casos de uso UML

```mermaid
flowchart LR
  P["Operador de produção"]
  Q["Responsável de qualidade"]
  L["Responsável de logística"]
  A["Administrador"]
  subgraph TG["TraceGlass"]
    OP(["Registar operação de produção · RF03"])
    CO(["Registar consumo de matérias-primas · RF04"])
    PF(["Registar e consultar lotes finais · RF05"])
    RT(["Consultar rastreabilidade para trás · RF07"])
    RF(["Consultar rastreabilidade para a frente · RF08, RF09"])
    PE(["Pesquisar lote por categoria e código · RF11"])
    HI(["Consultar histórico do lote · RF10"])
    PA(["Consultar indicadores no painel · RF12"])
    MP(["Registar lotes de matérias-primas · RF02"])
    CL(["Registar clientes · RF06"])
    EX(["Registar expedições de lotes finais · RF06"])
    FO(["Registar e consultar fornecedores · RF01"])
  end
  P --- OP & CO & PF
  Q --- RT & RF & HI & PA
  L --- MP & CL & EX
  A --- FO
  RT -. "«include»" .-> PE
  RF -. "«include»" .-> PE
```

As duas consultas incluem a pesquisa por categoria e código. A escolha de atribuir a consulta do histórico e do painel ao responsável de qualidade serve de base para a primeira versão do protótipo.

| Consulta | Entrada de demonstração | Resultado esperado |
|---|---|---|
| Para trás | Produto final `PA-PB-240618-01` | `MP-VID-240618-A`, `MP-PVB-240617-B` e `MP-CER-240614-C`, com os respetivos fornecedores |
| Para a frente | Matéria-prima `MP-PVB-240617-B` | `PA-PB-240618-01` e `PA-VG-240619-02`, com expedição registada, e `PA-PB-240619-04`, sem expedição |

Se o código não existir na categoria escolhida, apresenta-se «Lote não encontrado». Um lote sem consumos tem um estado próprio. Um lote final sem expedição continua a aparecer nos resultados da consulta para a frente.
