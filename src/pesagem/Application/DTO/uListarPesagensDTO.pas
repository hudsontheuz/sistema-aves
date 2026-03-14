unit uListarPesagensDTO;

interface

uses
  System.SysUtils;

type
  TPesagemListItemOutput = record
    DataPesagem: TDate;
    PesoMedio: Double;
    QuantidadePesada: Integer;
  end;

  TPesagemListArray = array of TPesagemListItemOutput;

implementation

end.
