unit uFrmMain;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Classes,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Vcl.ExtCtrls,
  Vcl.StdCtrls;

type
  TFrmMain = class(TForm)
    pnlMenu: TPanel;
    pnlHeader: TPanel;
    pnlContainer: TPanel;
    btnLotes: TButton;
    btnPesagens: TButton;
    btnMortalidade: TButton;
    btnResumo: TButton;
    lblTitulo: TLabel;
    lblSubtitulo: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure btnLotesClick(Sender: TObject);
    procedure btnPesagensClick(Sender: TObject);
    procedure btnMortalidadeClick(Sender: TObject);
    procedure btnResumoClick(Sender: TObject);
  private
    FFormAtual: TForm;
    function GarantirConexao: Boolean;
    procedure TrocarTela(AFormClass: TFormClass);
  public
  end;

var
  FrmMain: TFrmMain;

implementation

{$R *.dfm}

uses
  uDatabaseDM,
  uFrmLote,
  uFrmPesagem,
  uFrmMortalidade,
  uFrmResumoLote;

procedure TFrmMain.FormCreate(Sender: TObject);
begin
  if GarantirConexao then
    TrocarTela(TFrmLote);
end;

function TFrmMain.GarantirConexao: Boolean;
var
  Erro: string;
begin
  if dmDatabase.IsConnected then
    Exit(True);

  Result := dmDatabase.TryConnect(Erro);
  if not Result then
  begin
    MessageDlg(
      'Não foi possível conectar ao Firebird.' + sLineBreak + sLineBreak +
      'Verifique o arquivo do banco e as credenciais em uDbConfig.pas.' +
      sLineBreak +
      'Caminho esperado: ' + dmDatabase.Connection.Params.Database +
      sLineBreak + sLineBreak + 'Detalhes: ' + Erro,
      mtError, [mbOK], 0);
  end;
end;

procedure TFrmMain.TrocarTela(AFormClass: TFormClass);
var
  NovoForm: TForm;
begin
  if not GarantirConexao then
    Exit;

  NovoForm := nil;
  try
    NovoForm := AFormClass.Create(Self);
    NovoForm.BorderStyle := bsNone;
    NovoForm.Align := alClient;
    NovoForm.Parent := pnlContainer;
    NovoForm.Show;

    if Assigned(FFormAtual) then
      FreeAndNil(FFormAtual);

    FFormAtual := NovoForm;
  except
    NovoForm.Free;
    raise;
  end;
end;

procedure TFrmMain.btnLotesClick(Sender: TObject);
begin
  TrocarTela(TFrmLote);
end;

procedure TFrmMain.btnMortalidadeClick(Sender: TObject);
begin
  TrocarTela(TFrmMortalidade);
end;

procedure TFrmMain.btnPesagensClick(Sender: TObject);
begin
  TrocarTela(TFrmPesagem);
end;

procedure TFrmMain.btnResumoClick(Sender: TObject);
begin
  TrocarTela(TFrmResumoLote);
end;

end.
