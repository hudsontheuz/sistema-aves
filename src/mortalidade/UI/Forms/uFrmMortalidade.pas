unit uFrmMortalidade;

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
  uIMortalidadeRepository,
  uListarLotesUseCase,
  uRegistrarMortalidadeUseCase,
  uListarMortalidadesUseCase,
  uObterResumoLoteUseCase;

type
  TFrmMortalidade = class(TForm)
    pnlTitulo: TPanel;
    lblTitulo: TLabel;
    pnlFormulario: TPanel;
    lblLote: TLabel;
    cbLote: TComboBox;
    lblDataMortalidade: TLabel;
    dtpDataMortalidade: TDateTimePicker;
    lblQuantidadeMorta: TLabel;
    edtQuantidadeMorta: TEdit;
    lblObservacao: TLabel;
    edtObservacao: TEdit;
    btnSalvar: TButton;
    pnlIndicador: TPanel;
    lblIndicador: TLabel;
    grdMortalidade: TDBGrid;
    procedure FormCreate(Sender: TObject);
    procedure cbLoteChange(Sender: TObject);
    procedure btnSalvarClick(Sender: TObject);
    procedure edtQuantidadeMortaKeyPress(Sender: TObject; var Key: Char);
  private
    FLoteRepo: ILoteRepository;
    FMortalidadeRepo: IMortalidadeRepository;
    FListarLotesUseCase: TListarLotesUseCase;
    FRegistrarUseCase: TRegistrarMortalidadeUseCase;
    FListarUseCase: TListarMortalidadesUseCase;
    FResumoUseCase: TObterResumoLoteUseCase;
    FPesagemRepo: IPesagemRepository;
    FMemTable: TFDMemTable;
    FDataSource: TDataSource;
    procedure PrepararGrid;
    procedure CarregarLotes;
    procedure CarregarMortalidades(ALoteId: Integer);
    procedure AtualizarIndicador(ALoteId: Integer);
    function LoteSelecionado: Integer;
    procedure LimparCampos;
  public
    destructor Destroy; override;
  end;

var
  FrmMortalidade: TFrmMortalidade;

implementation

{$R *.dfm}

uses
  uDatabaseDM,
  uLoteRepositoryFB,
  uPesagemRepositoryFB,
  uMortalidadeRepositoryFB,
  uListarLotesDTO,
  uRegistrarMortalidadeDTO,
  uListarMortalidadesDTO,
  uResumoLoteDTO,
  uViewUtils;

procedure TFrmMortalidade.FormCreate(Sender: TObject);
begin
  FLoteRepo := TLoteRepositoryFB.Create(dmDatabase.Connection);
  FPesagemRepo := TPesagemRepositoryFB.Create(dmDatabase.Connection);
  FMortalidadeRepo := TMortalidadeRepositoryFB.Create(dmDatabase.Connection);
  FListarLotesUseCase := TListarLotesUseCase.Create(FLoteRepo);
  FRegistrarUseCase := TRegistrarMortalidadeUseCase.Create(FLoteRepo, FMortalidadeRepo);
  FListarUseCase := TListarMortalidadesUseCase.Create(FMortalidadeRepo);
  FResumoUseCase := TObterResumoLoteUseCase.Create(FLoteRepo, FPesagemRepo, FMortalidadeRepo);
  PrepararGrid;
  CarregarLotes;
  LimparCampos;
end;

destructor TFrmMortalidade.Destroy;
begin
  FListarLotesUseCase.Free;
  FRegistrarUseCase.Free;
  FListarUseCase.Free;
  FResumoUseCase.Free;
  inherited Destroy;
end;

procedure TFrmMortalidade.PrepararGrid;
begin
  FMemTable := TFDMemTable.Create(Self);
  FMemTable.FieldDefs.Add('DATA_MORTALIDADE', ftDate);
  FMemTable.FieldDefs.Add('QUANTIDADE_MORTA', ftInteger);
  FMemTable.FieldDefs.Add('OBSERVACAO', ftString, 255);
  FMemTable.CreateDataSet;

  FDataSource := TDataSource.Create(Self);
  FDataSource.DataSet := FMemTable;
  grdMortalidade.DataSource := FDataSource;
end;

procedure TFrmMortalidade.CarregarLotes;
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

function TFrmMortalidade.LoteSelecionado: Integer;
begin
  Result := ComboSelectedId(cbLote);
end;

procedure TFrmMortalidade.CarregarMortalidades(ALoteId: Integer);
var
  Dados: TMortalidadeListArray;
  I: Integer;
begin
  Dados := FListarUseCase.Execute(ALoteId);
  FMemTable.EmptyDataSet;
  for I := Low(Dados) to High(Dados) do
  begin
    FMemTable.Append;
    FMemTable.FieldByName('DATA_MORTALIDADE').AsDateTime := Dados[I].DataMortalidade;
    FMemTable.FieldByName('QUANTIDADE_MORTA').AsInteger := Dados[I].QuantidadeMorta;
    FMemTable.FieldByName('OBSERVACAO').AsString := Dados[I].Observacao;
    FMemTable.Post;
  end;
end;

procedure TFrmMortalidade.AtualizarIndicador(ALoteId: Integer);
var
  Resumo: TResumoLoteOutput;
begin
  Resumo := FResumoUseCase.Execute(ALoteId);
  DefinirIndicador(pnlIndicador, lblIndicador,
    Resumo.IndicadorSaude, Resumo.PercentualMortalidade);
end;

procedure TFrmMortalidade.cbLoteChange(Sender: TObject);
var
  IdLote: Integer;
begin
  IdLote := LoteSelecionado;
  if IdLote > 0 then
  begin
    CarregarMortalidades(IdLote);
    AtualizarIndicador(IdLote);
  end
  else
    FMemTable.EmptyDataSet;
end;

procedure TFrmMortalidade.btnSalvarClick(Sender: TObject);
var
  Input: TRegistrarMortalidadeInput;
  Output: TRegistrarMortalidadeOutput;
begin
  try
    Input.LoteId := LoteSelecionado;
    Input.DataMortalidade := dtpDataMortalidade.Date;
    Input.QuantidadeMorta := StrToInt(Trim(edtQuantidadeMorta.Text));
    Input.Observacao := Trim(edtObservacao.Text);

    Output := FRegistrarUseCase.Execute(Input);
    MessageDlg('Mortalidade registrada com sucesso.', mtInformation, [mbOK], 0);
    DefinirIndicador(pnlIndicador, lblIndicador,
      Output.IndicadorAtual, Output.PercentualAtual);
    CarregarMortalidades(Input.LoteId);
    LimparCampos;
  except
    on E: Exception do
      MessageDlg(E.Message, mtError, [mbOK], 0);
  end;
end;

procedure TFrmMortalidade.LimparCampos;
begin
  dtpDataMortalidade.Date := Date;
  edtQuantidadeMorta.Clear;
  edtObservacao.Clear;
  pnlIndicador.Color := clBtnFace;
  lblIndicador.Caption := 'Selecione um lote para ver o indicador';
end;

procedure TFrmMortalidade.edtQuantidadeMortaKeyPress(Sender: TObject;
  var Key: Char);
begin
  if not CharInSet(Key, ['0'..'9', #8]) then
    Key := #0;
end;

end.
