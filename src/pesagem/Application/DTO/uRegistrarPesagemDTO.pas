unit uRegistrarPesagemDTO;

interface

uses
  System.SysUtils;

type
  TRegistrarPesagemInput = record
    LoteId: Integer;
    DataPesagem: TDate;
    PesoMedio: Double;
    QuantidadePesada: Integer;
  end;

  TRegistrarPesagemOutput = record
    PesoMedioGeralAtual: Double;
  end;

implementation

end.
