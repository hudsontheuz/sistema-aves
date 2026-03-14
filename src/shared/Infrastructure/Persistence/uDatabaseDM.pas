unit uDatabaseDM;

interface

uses
  System.SysUtils,
  System.Classes,
  FireDAC.Comp.Client,
  FireDAC.Phys.FB,
  FireDAC.Phys,
  FireDAC.Stan.Intf,
  FireDAC.Stan.Option,
  FireDAC.Stan.Error,
  FireDAC.UI.Intf,
  FireDAC.Stan.Def,
  FireDAC.Stan.Pool,
  FireDAC.Stan.Async,
  FireDAC.Stan.Param,
  FireDAC.DatS,
  FireDAC.DApt.Intf,
  FireDAC.DApt,
  FireDAC.Comp.DataSet,
  FireDAC.Phys.Intf,
  FireDAC.Phys.IBBase,
  FireDAC.VCLUI.Wait,
  Data.DB,
  System.IOUtils;

type
  TdmDatabase = class(TDataModule)
  private
    FConnection: TFDConnection;
    FDriverLink: TFDPhysFBDriverLink;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Connect;
    procedure EnsureDatabaseReady;
    function TryConnect(out AError: string): Boolean;
    function IsConnected: Boolean;
    property Connection: TFDConnection read FConnection;
  end;

var
  dmDatabase: TdmDatabase;

implementation

{$R *.dfm}

uses
  uDbConfig,
  uDatabaseMigrator;

{%CLASSGROUP 'Vcl.Controls.TControl'}

constructor TdmDatabase.Create(AOwner: TComponent);
var
  DatabaseDir: string;
begin
  inherited Create(AOwner);

  DatabaseDir := ExtractFileDir(DefaultDatabasePath);
  if not TDirectory.Exists(DatabaseDir) then
    TDirectory.CreateDirectory(DatabaseDir);

  FDriverLink := TFDPhysFBDriverLink.Create(Self);
  FDriverLink.VendorLib := 'C:\Program Files\Firebird\Firebird_4_0\fbclient.dll';

  FConnection := TFDConnection.Create(Self);
  FConnection.LoginPrompt := False;
  FConnection.Params.Clear;
  FConnection.Params.Add('DriverID=FB');
  FConnection.Params.Add('Protocol=TCPIP');
  FConnection.Params.Add('Server=' + DB_SERVER);
  FConnection.Params.Add('Port=' + IntToStr(DB_PORT));
  FConnection.Params.Add('Database=' + DefaultDatabasePath);
  FConnection.Params.Add('User_Name=' + DB_USER);
  FConnection.Params.Add('Password=' + DB_PASSWORD);
  FConnection.Params.Add('CharacterSet=UTF8');
  FConnection.Params.Add('OpenMode=OpenOrCreate');
end;

destructor TdmDatabase.Destroy;
begin
  if Assigned(FConnection) and FConnection.Connected then
    FConnection.Close;
  inherited Destroy;
end;

procedure TdmDatabase.Connect;
begin
  if not Assigned(FConnection) then
    raise Exception.Create('Conexão com banco não foi inicializada.');

  if not FConnection.Connected then
    FConnection.Connected := True;
end;

procedure TdmDatabase.EnsureDatabaseReady;
var
  Migrator: TDatabaseMigrator;
begin
  Connect;

  Migrator := TDatabaseMigrator.Create(FConnection, DatabaseScriptsPath);
  try
    Migrator.ApplyPendingMigrations;
  finally
    Migrator.Free;
  end;
end;

function TdmDatabase.TryConnect(out AError: string): Boolean;
begin
  AError := '';
  try
    EnsureDatabaseReady;
    Result := True;
  except
    on E: Exception do
    begin
      AError := E.Message;
      Result := False;
    end;
  end;
end;

function TdmDatabase.IsConnected: Boolean;
begin
  Result := Assigned(FConnection) and FConnection.Connected;
end;

end.
