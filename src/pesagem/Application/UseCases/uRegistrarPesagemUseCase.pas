unit uRegistrarPesagemUseCase;

interface

uses
  uILoteRepository,
  uIPesagemRepository,
  uRegistrarPesagemDTO;

type
  TRegistrarPesagemUseCase = class
  private
    FLoteRepo: ILoteRepository;
    FPesagemRepo: IPesagemRepository;
  public
    constructor Create(const ALoteRepo: ILoteRepository;
      const APesagemRepo: IPesagemRepository);
    function Execute(const Input: TRegistrarPesagemInput): TRegistrarPesagemOutput;
  end;

implementation

uses
  uLoteEntity,
  uLoteDomainException,
  uPesagemEntity;

constructor TRegistrarPesagemUseCase.Create(const ALoteRepo: ILoteRepository;
  const APesagemRepo: IPesagemRepository);
begin
  FLoteRepo := ALoteRepo;
  FPesagemRepo := APesagemRepo;
end;

function TRegistrarPesagemUseCase.Execute(
  const Input: TRegistrarPesagemInput): TRegistrarPesagemOutput;
var
  Lote: TLote;
  Pesagem: TPesagem;
begin
  Lote := FLoteRepo.GetById(Input.LoteId);
  try
    if Lote = nil then
      raise ELoteDomainException.Create('Lote não encontrado.');

    Pesagem := TPesagem.Create(Input.LoteId, Input.DataPesagem,
      Input.PesoMedio, Input.QuantidadePesada);
    try
      Pesagem.Validar;
      Lote.ValidarQuantidadePesada(Input.QuantidadePesada);
      FPesagemRepo.Registrar(Pesagem);
      Result.PesoMedioGeralAtual := FLoteRepo.ObterPesoMedioGeral(Input.LoteId);
    finally
      Pesagem.Free;
    end;
  finally
    Lote.Free;
  end;
end;

end.
