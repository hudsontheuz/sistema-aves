unit uIPesagemRepository;

interface

uses
  System.Generics.Collections,
  uPesagemEntity;

type
  IPesagemRepository = interface
    ['{7A4F601D-E2D4-47F8-A9E8-71A7815B304A}']
    procedure Registrar(const APesagem: TPesagem);
    function ListByLote(ALoteId: Integer): TObjectList<TPesagem>;
    function ObterTotalPesado(ALoteId: Integer): Integer;
  end;

implementation

end.
