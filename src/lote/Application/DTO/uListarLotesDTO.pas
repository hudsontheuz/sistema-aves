unit uListarLotesDTO;

interface

uses
  System.SysUtils;

type
  TLoteListItemOutput = record
    Id: Integer;
    Descricao: string;
    DataEntrada: TDate;
    QuantidadeInicial: Integer;
    PesoMedioGeral: Double;
  end;

  TLoteListArray = array of TLoteListItemOutput;

implementation

end.
