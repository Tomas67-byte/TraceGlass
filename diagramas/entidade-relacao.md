# Modelo entidade–relação

```mermaid
erDiagram
  FORNECEDOR ||--o{ LOTE_MATERIA_PRIMA : fornece
  LOTE_MATERIA_PRIMA ||--o{ CONSUMO_MATERIA_PRIMA : participa
  OPERACAO_PRODUCAO ||--o{ CONSUMO_MATERIA_PRIMA : regista
  LOTE_PRODUTO_FINAL ||--o{ OPERACAO_PRODUCAO : agrega
  CLIENTE ||--o{ EXPEDICAO : recebe
  EXPEDICAO ||--|{ LINHA_EXPEDICAO : inclui
  LOTE_PRODUTO_FINAL ||--o{ LINHA_EXPEDICAO : identifica
  FORNECEDOR {
    int id PK
    string nome
  }
  LOTE_MATERIA_PRIMA {
    int id PK
    string codigo UK
    int fornecedor_id FK
    string tipo_material
    decimal quantidade_recebida
    date data_rececao
  }
  LOTE_PRODUTO_FINAL {
    int id PK
    string codigo UK
  }
  OPERACAO_PRODUCAO {
    int id PK
    int lote_produto_final_id FK
    date data_operacao
    string tipo_operacao
  }
  CONSUMO_MATERIA_PRIMA {
    int operacao_id PK, FK
    int lote_materia_prima_id PK, FK
    decimal quantidade
  }
  CLIENTE {
    int id PK
    string nome
  }
  EXPEDICAO {
    int id PK
    int cliente_id FK
    date data_expedicao
  }
  LINHA_EXPEDICAO {
    int expedicao_id PK, FK
    int lote_produto_final_id PK, FK
  }
```

- A unicidade do código é aplicada em cada tabela de lotes. A pesquisa recebe categoria e código.
- As tabelas associativas resolvem as relações muitos-para-muitos. Cada par operação/lote guarda a quantidade total consumida. Cada par expedição/lote aparece uma vez.
- O registo de uma expedição deve validar que existe pelo menos uma linha. Os lotes finais sem linhas de expedição devem continuar visíveis na consulta para a frente.
