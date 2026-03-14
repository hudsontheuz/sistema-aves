unit uListarLotesUseCase;

interface

uses
  uILoteRepository,
  uListarLotesDTO;

type
  TListarLotesUseCase = class
  private
    FRepo: ILoteRepository;
  public
    constructor Create(const ARepo: ILoteRepository);
    function Execute: TLoteListArray;
  end;

implementation

uses
  System.Generics.Collections,
  uLoteEntity;

constructor TListarLotesUseCase.Create(const ARepo: ILoteRepository);
begin
  FRepo := ARepo;
end;

function TListarLotesUseCase.Execute: TLoteListArray;
var
  Lotes: TObjectList<TLote>;
  I: Integer;
begin
  Lotes := FRepo.ListAll;
  try
    SetLength(Result, Lotes.Count);
    for I := 0 to Lotes.Count - 1 do
    begin
      Result[I].Id := Lotes[I].Id;
      Result[I].Descricao := Lotes[I].Descricao;
      Result[I].DataEntrada := Lotes[I].DataEntrada;
      Result[I].QuantidadeInicial := Lotes[I].QuantidadeInicial;
      Result[I].PesoMedioGeral := Lotes[I].PesoMedioGeral;
    end;
  finally
    Lotes.Free;
  end;
end;

end.
