unit uDbConfig;

interface

uses
  System.SysUtils;

const
  DB_SERVER = 'localhost';
  DB_PORT = 3050;
  DB_USER = 'SYSDBA';
  DB_PASSWORD = '1234';

function DefaultDatabasePath: string;
function DatabaseScriptsPath: string;

implementation

function DefaultDatabasePath: string;
begin
  Result := 'C:\firebird\AVALIACAOAVIARIO.FDB';
end;

function DatabaseScriptsPath: string;
begin
  Result := IncludeTrailingPathDelimiter(ExtractFilePath(ParamStr(0))) +
    'database';
end;

end.
