unit uCriarLoteUseCase;

interface

uses
  uILoteRepository,
  uCriarLoteDTO;

type
  TCriarLoteUseCase = class
  private
    FRepo: ILoteRepository;
  public
    constructor Create(const ARepo: ILoteRepository);
    function Execute(const Input: TCriarLoteInput): TCriarLoteOutput;
  end;

implementation

uses
  uLoteEntity;

constructor TCriarLoteUseCase.Create(const ARepo: ILoteRepository);
begin
  FRepo := ARepo;
end;

function TCriarLoteUseCase.Execute(
  const Input: TCriarLoteInput): TCriarLoteOutput;
var
  Lote: TLote;
begin
  Lote := TLote.Create(0, Input.Descricao, Input.DataEntrada,
    Input.QuantidadeInicial, 0);
  try
    Lote.ValidarParaCriacao;
    Result.Id := FRepo.Save(Lote);
    Result.Descricao := Input.Descricao;
    Result.DataEntrada := Input.DataEntrada;
    Result.QuantidadeInicial := Input.QuantidadeInicial;
  finally
    Lote.Free;
  end;
end;

end.
