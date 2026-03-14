unit uDatabaseMigrator;

interface

uses
  System.SysUtils,
  FireDAC.Comp.Client;

type
  TDatabaseMigrator = class
  private
    FConnection: TFDConnection;
    FDatabaseDir: string;
    function MigrationTableExists: Boolean;
    function CoreSchemaExists: Boolean;
    function MigrationApplied(const AFileName: string): Boolean;
    function DatabaseScriptDir: string;
    procedure EnsureMigrationTable;
    procedure MarkMigrationApplied(const AFileName: string);
    procedure ExecuteScript(const AFilePath: string);
  public
    constructor Create(AConnection: TFDConnection; const ADatabaseDir: string);
    procedure ApplyPendingMigrations;
  end;

implementation

uses
  System.Classes,
  System.IOUtils,
  FireDAC.Comp.Script,
  FireDAC.Comp.ScriptCommands,
  FireDAC.Stan.Intf,
  FireDAC.Stan.Param;

{ TDatabaseMigrator }

constructor TDatabaseMigrator.Create(AConnection: TFDConnection; const ADatabaseDir: string);
begin
  inherited Create;
  FConnection := AConnection;
  FDatabaseDir := IncludeTrailingPathDelimiter(ADatabaseDir);
end;

function TDatabaseMigrator.DatabaseScriptDir: string;
begin
  Result := FDatabaseDir;
end;

procedure TDatabaseMigrator.ExecuteScript(const AFilePath: string);
var
  Script: TFDScript;
begin
  Script := TFDScript.Create(nil);
  try
    Script.Connection := FConnection;
    Script.SQLScriptFileName := AFilePath;
    Script.ValidateAll;
    Script.ExecuteAll;
  finally
    Script.Free;
  end;
end;

function TDatabaseMigrator.MigrationTableExists: Boolean;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := FConnection;
    Query.SQL.Text :=
      'SELECT COUNT(*) AS QTD ' +
      'FROM RDB$RELATIONS ' +
      'WHERE COALESCE(RDB$SYSTEM_FLAG, 0) = 0 ' +
      '  AND TRIM(RDB$RELATION_NAME) = :NOME';
    Query.ParamByName('NOME').AsString := 'APP_MIGRATIONS';
    Query.Open;
    Result := Query.FieldByName('QTD').AsInteger > 0;
  finally
    Query.Free;
  end;
end;

function TDatabaseMigrator.CoreSchemaExists: Boolean;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := FConnection;
    Query.SQL.Text :=
      'SELECT COUNT(*) AS QTD ' +
      'FROM RDB$RELATIONS ' +
      'WHERE COALESCE(RDB$SYSTEM_FLAG, 0) = 0 ' +
      '  AND TRIM(RDB$RELATION_NAME) = :NOME';
    Query.ParamByName('NOME').AsString := 'TAB_LOTE_AVES';
    Query.Open;
    Result := Query.FieldByName('QTD').AsInteger > 0;
  finally
    Query.Free;
  end;
end;

procedure TDatabaseMigrator.EnsureMigrationTable;
begin
  if MigrationTableExists then
    Exit;

  FConnection.ExecSQL(
    'CREATE TABLE APP_MIGRATIONS (' +
    '  FILE_NAME VARCHAR(255) NOT NULL, ' +
    '  APPLIED_AT TIMESTAMP NOT NULL, ' +
    '  CONSTRAINT PK_APP_MIGRATIONS PRIMARY KEY (FILE_NAME)' +
    ')'
  );
end;

function TDatabaseMigrator.MigrationApplied(const AFileName: string): Boolean;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := FConnection;
    Query.SQL.Text := 'SELECT COUNT(*) AS QTD FROM APP_MIGRATIONS WHERE FILE_NAME = :FILE_NAME';
    Query.ParamByName('FILE_NAME').AsString := AFileName;
    Query.Open;
    Result := Query.FieldByName('QTD').AsInteger > 0;
  finally
    Query.Free;
  end;
end;

procedure TDatabaseMigrator.MarkMigrationApplied(const AFileName: string);
begin
  FConnection.ExecSQL(
    'INSERT INTO APP_MIGRATIONS (FILE_NAME, APPLIED_AT) VALUES (:FILE_NAME, CURRENT_TIMESTAMP)',
    [AFileName]
  );
end;

procedure TDatabaseMigrator.ApplyPendingMigrations;
var
  Files: TArray<string>;
  FilePath: string;
  FileName: string;
  SortedFiles: TStringList;
begin
  if not TDirectory.Exists(DatabaseScriptDir) then
    raise Exception.Create('Pasta de scripts não encontrada: ' + DatabaseScriptDir);

  if CoreSchemaExists and (not MigrationTableExists) then
    Exit;

  EnsureMigrationTable;

  Files := TDirectory.GetFiles(DatabaseScriptDir, '*.sql');
  SortedFiles := TStringList.Create;
  try
    for FilePath in Files do
      SortedFiles.Add(FilePath);

    SortedFiles.Sort;

    for FilePath in SortedFiles do
    begin
      FileName := ExtractFileName(FilePath);

      if MigrationApplied(FileName) then
        Continue;

      ExecuteScript(FilePath);
      MarkMigrationApplied(FileName);
    end;
  finally
    SortedFiles.Free;
  end;
end;

end.
