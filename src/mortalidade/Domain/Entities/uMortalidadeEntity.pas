unit uMortalidadeEntity;

interface

uses
  System.SysUtils;

type
  TMortalidade = class
  private
    FLoteId: Integer;
    FDataMortalidade: TDate;
    FQuantidadeMorta: Integer;
    FObservacao: string;
  public
    constructor Create(ALoteId: Integer; ADataMortalidade: TDate;
      AQuantidadeMorta: Integer; const AObservacao: string);
    procedure Validar;

    property LoteId: Integer read FLoteId;
    property DataMortalidade: TDate read FDataMortalidade;
    property QuantidadeMorta: Integer read FQuantidadeMorta;
    property Observacao: string read FObservacao;
  end;

implementation

uses
  uMortalidadeDomainException;

constructor TMortalidade.Create(ALoteId: Integer; ADataMortalidade: TDate;
  AQuantidadeMorta: Integer; const AObservacao: string);
begin
  FLoteId := ALoteId;
  FDataMortalidade := ADataMortalidade;
  FQuantidadeMorta := AQuantidadeMorta;
  FObservacao := Trim(AObservacao);
end;

procedure TMortalidade.Validar;
begin
  if FLoteId <= 0 then
    raise EMortalidadeDomainException.Create('Selecione um lote válido.');

  if FQuantidadeMorta <= 0 then
    raise EMortalidadeDomainException.Create(
      'A quantidade morta deve ser maior que zero.');
end;

end.
