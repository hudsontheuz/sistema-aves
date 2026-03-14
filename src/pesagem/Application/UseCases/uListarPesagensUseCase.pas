unit uListarPesagensUseCase;

interface

uses
  uIPesagemRepository,
  uListarPesagensDTO;

type
  TListarPesagensUseCase = class
  private
    FRepo: IPesagemRepository;
  public
    constructor Create(const ARepo: IPesagemRepository);
    function Execute(ALoteId: Integer): TPesagemListArray;
  end;

implementation

uses
  System.Generics.Collections,
  uPesagemEntity;

constructor TListarPesagensUseCase.Create(const ARepo: IPesagemRepository);
begin
  FRepo := ARepo;
end;

function TListarPesagensUseCase.Execute(ALoteId: Integer): TPesagemListArray;
var
  Lista: TObjectList<TPesagem>;
  I: Integer;
begin
  Lista := FRepo.ListByLote(ALoteId);
  try
    SetLength(Result, Lista.Count);
    for I := 0 to Lista.Count - 1 do
    begin
      Result[I].DataPesagem := Lista[I].DataPesagem;
      Result[I].PesoMedio := Lista[I].PesoMedio;
      Result[I].QuantidadePesada := Lista[I].QuantidadePesada;
    end;
  finally
    Lista.Free;
  end;
end;

end.
