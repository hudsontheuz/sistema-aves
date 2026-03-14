unit uRegistrarMortalidadeUseCase;

interface

uses
  uILoteRepository,
  uIMortalidadeRepository,
  uRegistrarMortalidadeDTO;

type
  TRegistrarMortalidadeUseCase = class
  private
    FLoteRepo: ILoteRepository;
    FMortalidadeRepo: IMortalidadeRepository;
  public
    constructor Create(const ALoteRepo: ILoteRepository;
      const AMortalidadeRepo: IMortalidadeRepository);
    function Execute(const Input: TRegistrarMortalidadeInput):
      TRegistrarMortalidadeOutput;
  end;

implementation

uses
  uLoteEntity,
  uLoteDomainException,
  uMortalidadeEntity;

constructor TRegistrarMortalidadeUseCase.Create(const ALoteRepo: ILoteRepository;
  const AMortalidadeRepo: IMortalidadeRepository);
begin
  FLoteRepo := ALoteRepo;
  FMortalidadeRepo := AMortalidadeRepo;
end;

function TRegistrarMortalidadeUseCase.Execute(
  const Input: TRegistrarMortalidadeInput): TRegistrarMortalidadeOutput;
var
  Lote: TLote;
  Mortalidade: TMortalidade;
  TotalAtual: Integer;
begin
  Lote := FLoteRepo.GetById(Input.LoteId);
  try
    if Lote = nil then
      raise ELoteDomainException.Create('Lote não encontrado.');

    Mortalidade := TMortalidade.Create(Input.LoteId, Input.DataMortalidade,
      Input.QuantidadeMorta, Input.Observacao);
    try
      Mortalidade.Validar;
      TotalAtual := FMortalidadeRepo.ObterTotalMortalidade(Input.LoteId);
      Lote.ValidarNovaMortalidade(TotalAtual, Input.QuantidadeMorta);
      Result.PercentualAtual := FMortalidadeRepo.Registrar(Mortalidade);
      Result.IndicadorAtual :=
        Lote.ObterIndicadorSaude(TotalAtual + Input.QuantidadeMorta);
    finally
      Mortalidade.Free;
    end;
  finally
    Lote.Free;
  end;
end;

end.
