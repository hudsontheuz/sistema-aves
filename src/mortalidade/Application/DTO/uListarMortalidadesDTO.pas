unit uListarMortalidadesDTO;

interface

uses
  System.SysUtils;

type
  TMortalidadeListItemOutput = record
    DataMortalidade: TDate;
    QuantidadeMorta: Integer;
    Observacao: string;
  end;

  TMortalidadeListArray = array of TMortalidadeListItemOutput;

implementation

end.
