unit uPesagemRepositoryFB;

interface

uses
  System.Generics.Collections,
  FireDAC.Comp.Client,
  uIPesagemRepository,
  uPesagemEntity;

type
  TPesagemRepositoryFB = class(TInterfacedObject, IPesagemRepository)
  private
    FConnection: TFDConnection;
  public
    constructor Create(AConnection: TFDConnection);
    procedure Registrar(const APesagem: TPesagem);
    function ListByLote(ALoteId: Integer): TObjectList<TPesagem>;
    function ObterTotalPesado(ALoteId: Integer): Integer;
  end;

implementation

constructor TPesagemRepositoryFB.Create(AConnection: TFDConnection);
begin
  FConnection := AConnection;
end;

procedure TPesagemRepositoryFB.Registrar(const APesagem: TPesagem);
var
  SP: TFDStoredProc;
begin
  SP := TFDStoredProc.Create(nil);
  try
    SP.Connection := FConnection;
    SP.StoredProcName := 'PRCD_INSERIR_PESAGEM';
    SP.Prepare;
    SP.ParamByName('P_ID_LOTE').AsInteger := APesagem.LoteId;
    SP.ParamByName('P_DATA_PESAGEM').AsDate := APesagem.DataPesagem;
    SP.ParamByName('P_PESO_MEDIO').AsFMTBCD := APesagem.PesoMedio;
    SP.ParamByName('P_QUANTIDADE_PESADA').AsInteger := APesagem.QuantidadePesada;
    SP.ExecProc;
  finally
    SP.Free;
  end;
end;

function TPesagemRepositoryFB.ListByLote(ALoteId: Integer): TObjectList<TPesagem>;
var
  Qry: TFDQuery;
begin
  Result := TObjectList<TPesagem>.Create(True);
  Qry := TFDQuery.Create(nil);
  try
    Qry.Connection := FConnection;
    Qry.SQL.Text :=
      'SELECT DATA_PESAGEM, PESO_MEDIO, QUANTIDADE_PESADA ' +
      'FROM TAB_PESAGEM WHERE ID_LOTE_FK = :ID ' +
      'ORDER BY DATA_PESAGEM DESC, ID_PESAGEM DESC';
    Qry.ParamByName('ID').AsInteger := ALoteId;
    Qry.Open;

    while not Qry.Eof do
    begin
      Result.Add(TPesagem.Create(
        ALoteId,
        Qry.FieldByName('DATA_PESAGEM').AsDateTime,
        Qry.FieldByName('PESO_MEDIO').AsFloat,
        Qry.FieldByName('QUANTIDADE_PESADA').AsInteger
      ));
      Qry.Next;
    end;
  finally
    Qry.Free;
  end;
end;

function TPesagemRepositoryFB.ObterTotalPesado(ALoteId: Integer): Integer;
var
  Qry: TFDQuery;
begin
  Result := 0;
  Qry := TFDQuery.Create(nil);
  try
    Qry.Connection := FConnection;
    Qry.SQL.Text :=
      'SELECT COALESCE(SUM(QUANTIDADE_PESADA), 0) AS TOTAL_PESADO ' +
      'FROM TAB_PESAGEM WHERE ID_LOTE_FK = :ID';
    Qry.ParamByName('ID').AsInteger := ALoteId;
    Qry.Open;
    Result := Qry.FieldByName('TOTAL_PESADO').AsInteger;
  finally
    Qry.Free;
  end;
end;

end.
