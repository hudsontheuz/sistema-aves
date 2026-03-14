unit uRegistrarMortalidadeDTO;

interface

uses
  System.SysUtils,
  uLoteIndicadorSaude;

type
  TRegistrarMortalidadeInput = record
    LoteId: Integer;
    DataMortalidade: TDate;
    QuantidadeMorta: Integer;
    Observacao: string;
  end;

  TRegistrarMortalidadeOutput = record
    PercentualAtual: Double;
    IndicadorAtual: TIndicadorSaudeLote;
  end;

implementation

end.
