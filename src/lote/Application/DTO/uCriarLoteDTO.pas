unit uCriarLoteDTO;

interface

uses
  System.SysUtils;

type
  TCriarLoteInput = record
    Descricao: string;
    DataEntrada: TDate;
    QuantidadeInicial: Integer;
  end;

  TCriarLoteOutput = record
    Id: Integer;
    Descricao: string;
    DataEntrada: TDate;
    QuantidadeInicial: Integer;
  end;

implementation

end.
