unit uResumoLoteDTO;

interface

uses
  uLoteIndicadorSaude;

type
  TResumoLoteOutput = record
    LoteId: Integer;
    Descricao: string;
    QuantidadeInicial: Integer;
    PesoMedioGeral: Double;
    TotalPesado: Integer;
    TotalMorto: Integer;
    PercentualMortalidade: Double;
    IndicadorSaude: TIndicadorSaudeLote;
  end;

implementation

end.
