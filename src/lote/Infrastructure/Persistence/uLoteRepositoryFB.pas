unit uLoteRepositoryFB;

interface

uses
  System.Generics.Collections,
  FireDAC.Comp.Client,
  uILoteRepository,
  uLoteEntity;

type
  TLoteRepositoryFB = class(TInterfacedObject, ILoteRepository)
  private
    FConnection: TFDConnection;
  public
    constructor Create(AConnection: TFDConnection);
    function ExistsById(AId: Integer): Boolean;
    function GetById(AId: Integer): TLote;
    function ListAll: TObjectList<TLote>;
    function Save(const ALote: TLote): Integer;
    function ObterTotalMortalidade(AIdLote: Integer): Integer;
    function ObterPesoMedioGeral(AIdLote: Integer): Double;
  end;

implementation

uses
  System.SysUtils,
  FireDAC.Stan.Param;

constructor TLoteRepositoryFB.Create(AConnection: TFDConnection);
begin
  FConnection := AConnection;
end;

function TLoteRepositoryFB.ExistsById(AId: Integer): Boolean;
var
  Qry: TFDQuery;
begin
  Qry := TFDQuery.Create(nil);
  try
    Qry.Connection := FConnection;
    Qry.SQL.Text := 'SELECT 1 FROM TAB_LOTE_AVES WHERE ID_LOTE = :ID';
    Qry.ParamByName('ID').AsInteger := AId;
    Qry.Open;
    Result := not Qry.IsEmpty;
  finally
    Qry.Free;
  end;
end;

function TLoteRepositoryFB.GetById(AId: Integer): TLote;
var
  Qry: TFDQuery;
begin
  Result := nil;
  Qry := TFDQuery.Create(nil);
  try
    Qry.Connection := FConnection;
    Qry.SQL.Text :=
      'SELECT ID_LOTE, DESCRICAO, DATA_ENTRADA, QUANTIDADE_INICIAL, ' +
      'COALESCE(PESO_MEDIO_GERAL, 0) AS PESO_MEDIO_GERAL ' +
      'FROM TAB_LOTE_AVES WHERE ID_LOTE = :ID';
    Qry.ParamByName('ID').AsInteger := AId;
    Qry.Open;

    if not Qry.IsEmpty then
      Result := TLote.Create(
        Qry.FieldByName('ID_LOTE').AsInteger,
        Qry.FieldByName('DESCRICAO').AsString,
        Qry.FieldByName('DATA_ENTRADA').AsDateTime,
        Qry.FieldByName('QUANTIDADE_INICIAL').AsInteger,
        Qry.FieldByName('PESO_MEDIO_GERAL').AsFloat
      );
  finally
    Qry.Free;
  end;
end;

function TLoteRepositoryFB.ListAll: TObjectList<TLote>;
var
  Qry: TFDQuery;
begin
  Result := TObjectList<TLote>.Create(True);
  Qry := TFDQuery.Create(nil);
  try
    Qry.Connection := FConnection;
    Qry.SQL.Text :=
      'SELECT ID_LOTE, DESCRICAO, DATA_ENTRADA, QUANTIDADE_INICIAL, ' +
      'COALESCE(PESO_MEDIO_GERAL, 0) AS PESO_MEDIO_GERAL ' +
      'FROM TAB_LOTE_AVES ORDER BY ID_LOTE DESC';
    Qry.Open;

    while not Qry.Eof do
    begin
      Result.Add(TLote.Create(
        Qry.FieldByName('ID_LOTE').AsInteger,
        Qry.FieldByName('DESCRICAO').AsString,
        Qry.FieldByName('DATA_ENTRADA').AsDateTime,
        Qry.FieldByName('QUANTIDADE_INICIAL').AsInteger,
        Qry.FieldByName('PESO_MEDIO_GERAL').AsFloat
      ));
      Qry.Next;
    end;
  finally
    Qry.Free;
  end;
end;

function TLoteRepositoryFB.Save(const ALote: TLote): Integer;
var
  Qry: TFDQuery;
begin
  Qry := TFDQuery.Create(nil);
  try
    Qry.Connection := FConnection;
    Qry.SQL.Text :=
      'INSERT INTO TAB_LOTE_AVES ' +
      '(ID_LOTE, DESCRICAO, DATA_ENTRADA, QUANTIDADE_INICIAL, PESO_MEDIO_GERAL) ' +
      'VALUES (NEXT VALUE FOR SEQ_LOTE_AVES, :DESCRICAO, :DATA_ENTRADA, :QUANTIDADE_INICIAL, NULL) ' +
      'RETURNING ID_LOTE';
    Qry.ParamByName('DESCRICAO').AsString := ALote.Descricao;
    Qry.ParamByName('DATA_ENTRADA').AsDate := ALote.DataEntrada;
    Qry.ParamByName('QUANTIDADE_INICIAL').AsInteger := ALote.QuantidadeInicial;
    Qry.Open;
    Result := Qry.Fields[0].AsInteger;
  finally
    Qry.Free;
  end;
end;

function TLoteRepositoryFB.ObterPesoMedioGeral(AIdLote: Integer): Double;
var
  Qry: TFDQuery;
begin
  Result := 0;
  Qry := TFDQuery.Create(nil);
  try
    Qry.Connection := FConnection;
    Qry.SQL.Text :=
      'SELECT COALESCE(PESO_MEDIO_GERAL, 0) AS PESO_MEDIO_GERAL ' +
      'FROM TAB_LOTE_AVES WHERE ID_LOTE = :ID';
    Qry.ParamByName('ID').AsInteger := AIdLote;
    Qry.Open;
    if not Qry.IsEmpty then
      Result := Qry.FieldByName('PESO_MEDIO_GERAL').AsFloat;
  finally
    Qry.Free;
  end;
end;

function TLoteRepositoryFB.ObterTotalMortalidade(AIdLote: Integer): Integer;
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
    Qry.ParamByName('ID').AsInteger := AIdLote;
    Qry.Open;
    Result := Qry.FieldByName('TOTAL_MORTO').AsInteger;
  finally
    Qry.Free;
  end;
end;

end.
