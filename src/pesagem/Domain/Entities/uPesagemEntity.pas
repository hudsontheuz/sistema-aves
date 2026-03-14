unit uPesagemEntity;

interface

uses
  System.SysUtils;

type
  TPesagem = class
  private
    FLoteId: Integer;
    FDataPesagem: TDate;
    FPesoMedio: Double;
    FQuantidadePesada: Integer;
  public
    constructor Create(ALoteId: Integer; ADataPesagem: TDate;
      APesoMedio: Double; AQuantidadePesada: Integer);
    procedure Validar;

    property LoteId: Integer read FLoteId;
    property DataPesagem: TDate read FDataPesagem;
    property PesoMedio: Double read FPesoMedio;
    property QuantidadePesada: Integer read FQuantidadePesada;
  end;

implementation

uses
  uPesagemDomainException;

constructor TPesagem.Create(ALoteId: Integer; ADataPesagem: TDate;
  APesoMedio: Double; AQuantidadePesada: Integer);
begin
  FLoteId := ALoteId;
  FDataPesagem := ADataPesagem;
  FPesoMedio := APesoMedio;
  FQuantidadePesada := AQuantidadePesada;
end;

procedure TPesagem.Validar;
begin
  if FLoteId <= 0 then
    raise EPesagemDomainException.Create('Selecione um lote válido.');

  if FPesoMedio <= 0 then
    raise EPesagemDomainException.Create('O peso médio deve ser maior que zero.');

  if FQuantidadePesada <= 0 then
    raise EPesagemDomainException.Create(
      'A quantidade pesada deve ser maior que zero.');
end;

end.
