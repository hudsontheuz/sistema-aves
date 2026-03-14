unit uListarMortalidadesUseCase;

interface

uses
  uIMortalidadeRepository,
  uListarMortalidadesDTO;

type
  TListarMortalidadesUseCase = class
  private
    FRepo: IMortalidadeRepository;
  public
    constructor Create(const ARepo: IMortalidadeRepository);
    function Execute(ALoteId: Integer): TMortalidadeListArray;
  end;

implementation

uses
  System.Generics.Collections,
  uMortalidadeEntity;

constructor TListarMortalidadesUseCase.Create(const ARepo: IMortalidadeRepository);
begin
  FRepo := ARepo;
end;

function TListarMortalidadesUseCase.Execute(
  ALoteId: Integer): TMortalidadeListArray;
var
  Lista: TObjectList<TMortalidade>;
  I: Integer;
begin
  Lista := FRepo.ListByLote(ALoteId);
  try
    SetLength(Result, Lista.Count);
    for I := 0 to Lista.Count - 1 do
    begin
      Result[I].DataMortalidade := Lista[I].DataMortalidade;
      Result[I].QuantidadeMorta := Lista[I].QuantidadeMorta;
      Result[I].Observacao := Lista[I].Observacao;
    end;
  finally
    Lista.Free;
  end;
end;

end.
