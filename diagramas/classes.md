# Diagrama UML de classes

```mermaid
classDiagram
  class Fornecedor {
    +nome: Texto
  }
  class LoteMateriaPrima {
    +codigo: Texto
    +tipoMaterial: Texto
    +quantidadeRecebida: Decimal
    +dataRececao: Data
  }
  class OperacaoProducao {
    +data: Data
    +tipo: Texto
  }
  class ConsumoMateriaPrima {
    +quantidade: Decimal
  }
  class LoteProdutoFinal {
    +codigo: Texto
  }
  class Cliente {
    +nome: Texto
  }
  class Expedicao {
    +data: Data
  }
  class LinhaExpedicao
  Fornecedor "1" -- "0..*" LoteMateriaPrima : fornece
  LoteMateriaPrima "1" -- "0..*" ConsumoMateriaPrima : e utilizado em
  OperacaoProducao "1" *-- "0..*" ConsumoMateriaPrima : regista
  LoteProdutoFinal "1" -- "0..*" OperacaoProducao : agrega
  Cliente "1" -- "0..*" Expedicao : recebe
  Expedicao "1" *-- "1..*" LinhaExpedicao : inclui
  LoteProdutoFinal "1" -- "0..*" LinhaExpedicao : identifica
```

Cada consumo liga uma operação a um lote de matéria-prima e guarda a quantidade utilizada. Assume-se que um lote final pode reunir várias operações e ser repartido por várias expedições. Uma operação pode ficar registada antes de lhe serem associados consumos.
