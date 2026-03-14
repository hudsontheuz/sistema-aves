unit uMortalidadeRepositoryFB;

interface

uses
  System.Generics.Collections,
  FireDAC.Comp.Client,
  uIMortalidadeRepository,
  uMortalidadeEntity;

type
  TMortalidadeRepositoryFB = class(TInterfacedObject, IMortalidadeRepository)
  private
    FConnection: TFDConnection;
  public
    constructor Create(AConnection: TFDConnection);
    function Registrar(const AMortalidade: TMortalidade): Double;
    function ListByLote(ALoteId: Integer): TObjectList<TMortalidade>;
    function ObterTotalMortalidade(ALoteId: Integer): Integer;
  end;

implementation

constructor TMortalidadeRepositoryFB.Create(AConnection: TFDConnection);
begin
  FConnection := AConnection;
end;

function TMortalidadeRepositoryFB.Registrar(
  const AMortalidade: TMortalidade): Double;
var
  SP: TFDStoredProc;
begin
  Result := 0;
  SP := TFDStoredProc.Create(nil);
  try
    SP.Connection := FConnection;
    SP.StoredProcName := 'PRCD_INSERIR_MORTALIDADE';
    SP.Prepare;
    SP.ParamByName('P_ID_LOTE').AsInteger := AMortalidade.LoteId;
    SP.ParamByName('P_DATA_MORTALIDADE').AsDate := AMortalidade.DataMortalidade;
    SP.ParamByName('P_QUANTIDADE_MORTA').AsInteger := AMortalidade.QuantidadeMorta;
    SP.ParamByName('P_OBSERVACAO').AsString := AMortalidade.Observacao;
    SP.Open;
    Result := SP.FieldByName('P_PERCENTUAL').AsFloat;
  finally
    SP.Free;
  end;
end;

function TMortalidadeRepositoryFB.ListByLote(
  ALoteId: Integer): TObjectList<TMortalidade>;
var
  Qry: TFDQuery;
begin
  Result := TObjectList<TMortalidade>.Create(True);
  Qry := TFDQuery.Create(nil);
  try
    Qry.Connection := FConnection;
    Qry.SQL.Text :=
      'SELECT DATA_MORTALIDADE, QUANTIDADE_MORTA, OBSERVACAO ' +
      'FROM TAB_MORTALIDADE WHERE ID_LOTE_FK = :ID ' +
      'ORDER BY DATA_MORTALIDADE DESC, ID_MORTALIDADE DESC';
    Qry.ParamByName('ID').AsInteger := ALoteId;
    Qry.Open;

    while not Qry.Eof do
    begin
      Result.Add(TMortalidade.Create(
        ALoteId,
        Qry.FieldByName('DATA_MORTALIDADE').AsDateTime,
        Qry.FieldByName('QUANTIDADE_MORTA').AsInteger,
        Qry.FieldByName('OBSERVACAO').AsString
      ));
      Qry.Next;
    end;
  finally
    Qry.Free;
  end;
end;

function TMortalidadeRepositoryFB.ObterTotalMortalidade(ALoteId: Integer): Integer;
var
  Qry: TFDQuery;
begin
  Result := 0;
  Qry := TFDQuery.Create(nil);
  try
    Qry.Connection := FConnection;
    Qry.SQL.Text :=
      'SELECT COALESCE(SUM(QUANTIDADE_MORTA), 0) AS TOTAL_MORTO ' +
      'FROM TAB_MORTALIDADE WHERE ID_LOTE_FK = :ID';
    Qry.ParamByName('ID').AsInteger := ALoteId;
    Qry.Open;
    Result := Qry.FieldByName('TOTAL_MORTO').AsInteger;
  finally
    Qry.Free;
  end;
end;

end.
