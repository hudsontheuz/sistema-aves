unit uObterResumoLoteUseCase;

interface

uses
  uILoteRepository,
  uIPesagemRepository,
  uIMortalidadeRepository,
  uResumoLoteDTO;

type
  TObterResumoLoteUseCase = class
  private
    FLoteRepo: ILoteRepository;
    FPesagemRepo: IPesagemRepository;
    FMortalidadeRepo: IMortalidadeRepository;
  public
    constructor Create(const ALoteRepo: ILoteRepository;
      const APesagemRepo: IPesagemRepository;
      const AMortalidadeRepo: IMortalidadeRepository);
    function Execute(ALoteId: Integer): TResumoLoteOutput;
  end;

implementation

uses
  uLoteEntity,
  uLoteDomainException;

constructor TObterResumoLoteUseCase.Create(const ALoteRepo: ILoteRepository;
  const APesagemRepo: IPesagemRepository;
  const AMortalidadeRepo: IMortalidadeRepository);
begin
  FLoteRepo := ALoteRepo;
  FPesagemRepo := APesagemRepo;
  FMortalidadeRepo := AMortalidadeRepo;
end;

function TObterResumoLoteUseCase.Execute(ALoteId: Integer): TResumoLoteOutput;
var
  Lote: TLote;
begin
  Lote := FLoteRepo.GetById(ALoteId);
  try
    if Lote = nil then
      raise ELoteDomainException.Create('Lote não encontrado.');

    Result.LoteId := Lote.Id;
    Result.Descricao := Lote.Descricao;
    Result.QuantidadeInicial := Lote.QuantidadeInicial;
    Result.PesoMedioGeral := FLoteRepo.ObterPesoMedioGeral(ALoteId);
    Result.TotalPesado := FPesagemRepo.ObterTotalPesado(ALoteId);
    Result.TotalMorto := FMortalidadeRepo.ObterTotalMortalidade(ALoteId);
    Result.PercentualMortalidade :=
      Lote.CalcularPercentualMortalidade(Result.TotalMorto);
    Result.IndicadorSaude := Lote.ObterIndicadorSaude(Result.TotalMorto);
  finally
    Lote.Free;
  end;
end;

end.
