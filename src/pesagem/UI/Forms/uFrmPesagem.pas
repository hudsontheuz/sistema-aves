unit uFrmPesagem;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Classes,
  Data.DB,
  FireDAC.Comp.Client,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  Vcl.Grids,
  Vcl.DBGrids,
  Vcl.ComCtrls,
  uILoteRepository,
  uIPesagemRepository,
  uListarLotesUseCase,
  uRegistrarPesagemUseCase,
  uListarPesagensUseCase;

type
  TFrmPesagem = class(TForm)
    pnlTitulo: TPanel;
    lblTitulo: TLabel;
    pnlFormulario: TPanel;
    lblLote: TLabel;
    cbLote: TComboBox;
    lblDataPesagem: TLabel;
    dtpDataPesagem: TDateTimePicker;
    lblQuantidadePesada: TLabel;
    edtQuantidadePesada: TEdit;
    lblPesoMedio: TLabel;
    edtPesoMedio: TEdit;
    btnSalvar: TButton;
    lblPesoMedioAtual: TLabel;
    grdPesagens: TDBGrid;
    procedure FormCreate(Sender: TObject);
    procedure cbLoteChange(Sender: TObject);
    procedure btnSalvarClick(Sender: TObject);
    procedure edtQuantidadePesadaKeyPress(Sender: TObject; var Key: Char);
    procedure edtPesoMedioKeyPress(Sender: TObject; var Key: Char);
  private
    FLoteRepo: ILoteRepository;
    FPesagemRepo: IPesagemRepository;
    FListarLotesUseCase: TListarLotesUseCase;
    FRegistrarPesagemUseCase: TRegistrarPesagemUseCase;
    FListarPesagensUseCase: TListarPesagensUseCase;
    FMemTable: TFDMemTable;
    FDataSource: TDataSource;
    procedure PrepararGrid;
    procedure CarregarLotes;
    procedure CarregarPesagens(ALoteId: Integer);
    function LoteSelecionado: Integer;
    function LerPesoMedio: Double;
    procedure LimparCampos;
  public
    destructor Destroy; override;
  end;

var
  FrmPesagem: TFrmPesagem;

implementation

{$R *.dfm}

uses
  uDatabaseDM,
  uLoteRepositoryFB,
  uPesagemRepositoryFB,
  uListarLotesDTO,
  uRegistrarPesagemDTO,
  uListarPesagensDTO,
  uViewUtils;

procedure TFrmPesagem.FormCreate(Sender: TObject);
begin
  FLoteRepo := TLoteRepositoryFB.Create(dmDatabase.Connection);
  FPesagemRepo := TPesagemRepositoryFB.Create(dmDatabase.Connection);
  FListarLotesUseCase := TListarLotesUseCase.Create(FLoteRepo);
  FRegistrarPesagemUseCase := TRegistrarPesagemUseCase.Create(FLoteRepo, FPesagemRepo);
  FListarPesagensUseCase := TListarPesagensUseCase.Create(FPesagemRepo);
  PrepararGrid;
  CarregarLotes;
  LimparCampos;
end;

destructor TFrmPesagem.Destroy;
begin
  FListarLotesUseCase.Free;
  FRegistrarPesagemUseCase.Free;
  FListarPesagensUseCase.Free;
  inherited Destroy;
end;

procedure TFrmPesagem.PrepararGrid;
begin
  FMemTable := TFDMemTable.Create(Self);
  FMemTable.FieldDefs.Add('DATA_PESAGEM', ftDate);
  FMemTable.FieldDefs.Add('PESO_MEDIO', ftFloat);
  FMemTable.FieldDefs.Add('QUANTIDADE_PESADA', ftInteger);
  FMemTable.CreateDataSet;

  FDataSource := TDataSource.Create(Self);
  FDataSource.DataSet := FMemTable;
  grdPesagens.DataSource := FDataSource;
end;

procedure TFrmPesagem.CarregarLotes;
var
  Dados: TLoteListArray;
  I: Integer;
begin
  cbLote.Items.BeginUpdate;
  try
    cbLote.Clear;
    Dados := FListarLotesUseCase.Execute;
    for I := Low(Dados) to High(Dados) do
      PopularComboLote(cbLote, Dados[I].Id, Dados[I].Descricao);
  finally
    cbLote.Items.EndUpdate;
  end;
end;

function TFrmPesagem.LoteSelecionado: Integer;
begin
  Result := ComboSelectedId(cbLote);
end;

procedure TFrmPesagem.CarregarPesagens(ALoteId: Integer);
var
  Dados: TPesagemListArray;
  I: Integer;
begin
  Dados := FListarPesagensUseCase.Execute(ALoteId);
  FMemTable.EmptyDataSet;
  for I := Low(Dados) to High(Dados) do
  begin
    FMemTable.Append;
    FMemTable.FieldByName('DATA_PESAGEM').AsDateTime := Dados[I].DataPesagem;
    FMemTable.FieldByName('PESO_MEDIO').AsFloat := Dados[I].PesoMedio;
    FMemTable.FieldByName('QUANTIDADE_PESADA').AsInteger := Dados[I].QuantidadePesada;
    FMemTable.Post;
  end;

  lblPesoMedioAtual.Caption := 'Peso médio geral atual: ' +
    FormatFloat('0.00', FLoteRepo.ObterPesoMedioGeral(ALoteId));
end;

procedure TFrmPesagem.cbLoteChange(Sender: TObject);
var
  IdLote: Integer;
begin
  IdLote := LoteSelecionado;
  if IdLote > 0 then
    CarregarPesagens(IdLote)
  else
    FMemTable.EmptyDataSet;
end;

function TFrmPesagem.LerPesoMedio: Double;
var
  Texto: string;
  Fs: TFormatSettings;
begin
  Texto := Trim(edtPesoMedio.Text);
  Fs := TFormatSettings.Create;

  if not TryStrToFloat(Texto, Result, Fs) then
  begin
    Texto := StringReplace(Texto, ',', '.', [rfReplaceAll]);
    Fs.DecimalSeparator := '.';
    if not TryStrToFloat(Texto, Result, Fs) then
      raise Exception.Create('Peso médio inválido.');
  end;
end;

procedure TFrmPesagem.btnSalvarClick(Sender: TObject);
var
  Input: TRegistrarPesagemInput;
  Output: TRegistrarPesagemOutput;
begin
  try
    Input.LoteId := LoteSelecionado;
    Input.DataPesagem := dtpDataPesagem.Date;
    Input.QuantidadePesada := StrToInt(Trim(edtQuantidadePesada.Text));
    Input.PesoMedio := LerPesoMedio;

    Output := FRegistrarPesagemUseCase.Execute(Input);
    MessageDlg('Pesagem registrada com sucesso.', mtInformation, [mbOK], 0);
    lblPesoMedioAtual.Caption := 'Peso médio geral atual: ' +
      FormatFloat('0.00', Output.PesoMedioGeralAtual);
    CarregarPesagens(Input.LoteId);
    LimparCampos;
  except
    on E: Exception do
      MessageDlg(E.Message, mtError, [mbOK], 0);
  end;
end;

procedure TFrmPesagem.LimparCampos;
begin
  dtpDataPesagem.Date := Date;
  edtQuantidadePesada.Clear;
  edtPesoMedio.Clear;
end;

procedure TFrmPesagem.edtPesoMedioKeyPress(Sender: TObject; var Key: Char);
begin
  if not CharInSet(Key, ['0'..'9', ',', '.', #8]) then
    Key := #0;
end;

procedure TFrmPesagem.edtQuantidadePesadaKeyPress(Sender: TObject; var Key: Char);
begin
  if not CharInSet(Key, ['0'..'9', #8]) then
    Key := #0;
end;

end.
