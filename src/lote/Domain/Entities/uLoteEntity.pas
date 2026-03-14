unit uLoteEntity;

interface

uses
  System.SysUtils,
  uLoteIndicadorSaude;

type
  TLote = class
  private
    FId: Integer;
    FDescricao: string;
    FDataEntrada: TDate;
    FQuantidadeInicial: Integer;
    FPesoMedioGeral: Double;
  public
    constructor Create(AId: Integer; const ADescricao: string;
      const ADataEntrada: TDate; AQuantidadeInicial: Integer;
      APesoMedioGeral: Double = 0);

    procedure ValidarParaCriacao;
    procedure ValidarQuantidadePesada(AQuantidadePesada: Integer);
    procedure ValidarNovaMortalidade(ATotalMortalidadeAtual,
      ANovaMortalidade: Integer);
    function CalcularPercentualMortalidade(ATotalMortalidade: Integer): Double;
    function ObterIndicadorSaude(ATotalMortalidade: Integer): TIndicadorSaudeLote;

    property Id: Integer read FId;
    property Descricao: string read FDescricao;
    property DataEntrada: TDate read FDataEntrada;
    property QuantidadeInicial: Integer read FQuantidadeInicial;
    property PesoMedioGeral: Double read FPesoMedioGeral;
  end;

implementation

uses
  uLoteDomainException;

constructor TLote.Create(AId: Integer; const ADescricao: string;
  const ADataEntrada: TDate; AQuantidadeInicial: Integer;
  APesoMedioGeral: Double);
begin
  FId := AId;
  FDescricao := Trim(ADescricao);
  FDataEntrada := ADataEntrada;
  FQuantidadeInicial := AQuantidadeInicial;
  FPesoMedioGeral := APesoMedioGeral;
end;

procedure TLote.ValidarParaCriacao;
begin
  if FDescricao = '' then
    raise ELoteDomainException.Create('Informe a descrição do lote.');

  if FQuantidadeInicial <= 0 then
    raise ELoteDomainException.Create(
      'A quantidade inicial deve ser maior que zero.');
end;

procedure TLote.ValidarQuantidadePesada(AQuantidadePesada: Integer);
begin
  if AQuantidadePesada <= 0 then
    raise ELoteDomainException.Create(
      'A quantidade pesada deve ser maior que zero.');

  if AQuantidadePesada > FQuantidadeInicial then
    raise ELoteDomainException.Create(
      'A quantidade pesada não pode ultrapassar a quantidade inicial do lote.');
end;

procedure TLote.ValidarNovaMortalidade(ATotalMortalidadeAtual,
  ANovaMortalidade: Integer);
begin
  if ANovaMortalidade <= 0 then
    raise ELoteDomainException.Create(
      'A quantidade morta deve ser maior que zero.');

  if (ATotalMortalidadeAtual + ANovaMortalidade) > FQuantidadeInicial then
    raise ELoteDomainException.Create(
      'A soma das mortalidades não pode ultrapassar a quantidade inicial do lote.');
end;

function TLote.CalcularPercentualMortalidade(ATotalMortalidade: Integer): Double;
begin
  if FQuantidadeInicial <= 0 then
    Exit(0);

  Result := (ATotalMortalidade / FQuantidadeInicial) * 100;
end;

function TLote.ObterIndicadorSaude(
  ATotalMortalidade: Integer): TIndicadorSaudeLote;
var
  Percentual: Double;
begin
  Percentual := CalcularPercentualMortalidade(ATotalMortalidade);

  if Percentual < 5 then
    Result := islVerde
  else if Percentual <= 10 then
    Result := islAmarelo
  else
    Result := islVermelho;
end;

end.
