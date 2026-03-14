unit uFrmLote;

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
  uCriarLoteUseCase,
  uListarLotesUseCase;

type
  TFrmLote = class(TForm)
    pnlTitulo: TPanel;
    lblTitulo: TLabel;
    pnlFormulario: TPanel;
    lblDescricao: TLabel;
    edtDescricao: TEdit;
    lblDataEntrada: TLabel;
    dtpDataEntrada: TDateTimePicker;
    lblQuantidadeInicial: TLabel;
    edtQuantidadeInicial: TEdit;
    btnNovo: TButton;
    btnSalvar: TButton;
    grdLotes: TDBGrid;
    procedure FormCreate(Sender: TObject);
    procedure btnNovoClick(Sender: TObject);
    procedure btnSalvarClick(Sender: TObject);
    procedure edtQuantidadeInicialKeyPress(Sender: TObject; var Key: Char);
  private
    FRepo: ILoteRepository;
    FCriarLoteUseCase: TCriarLoteUseCase;
    FListarLotesUseCase: TListarLotesUseCase;
    FMemTable: TFDMemTable;
    FDataSource: TDataSource;
    procedure PrepararGrid;
    procedure LimparCampos;
    procedure CarregarGrid;
  public
    destructor Destroy; override;
  end;

var
  FrmLote: TFrmLote;

implementation

{$R *.dfm}

uses
  uDatabaseDM,
  uLoteRepositoryFB,
  uCriarLoteDTO,
  uListarLotesDTO;

procedure TFrmLote.FormCreate(Sender: TObject);
begin
  FRepo := TLoteRepositoryFB.Create(dmDatabase.Connection);
  FCriarLoteUseCase := TCriarLoteUseCase.Create(FRepo);
  FListarLotesUseCase := TListarLotesUseCase.Create(FRepo);
  PrepararGrid;
  LimparCampos;
  CarregarGrid;
end;

destructor TFrmLote.Destroy;
begin
  FCriarLoteUseCase.Free;
  FListarLotesUseCase.Free;
  inherited Destroy;
end;

procedure TFrmLote.PrepararGrid;
begin
  FMemTable := TFDMemTable.Create(Self);
  FMemTable.FieldDefs.Add('ID_LOTE', ftInteger);
  FMemTable.FieldDefs.Add('DESCRICAO', ftString, 100);
  FMemTable.FieldDefs.Add('DATA_ENTRADA', ftDate);
  FMemTable.FieldDefs.Add('QUANTIDADE_INICIAL', ftInteger);
  FMemTable.FieldDefs.Add('PESO_MEDIO_GERAL', ftFloat);
  FMemTable.CreateDataSet;

  FDataSource := TDataSource.Create(Self);
  FDataSource.DataSet := FMemTable;
  grdLotes.DataSource := FDataSource;
end;

procedure TFrmLote.CarregarGrid;
var
  Dados: TLoteListArray;
  I: Integer;
begin
  Dados := FListarLotesUseCase.Execute;
  FMemTable.DisableControls;
  try
    FMemTable.EmptyDataSet;
    for I := Low(Dados) to High(Dados) do
    begin
      FMemTable.Append;
      FMemTable.FieldByName('ID_LOTE').AsInteger := Dados[I].Id;
      FMemTable.FieldByName('DESCRICAO').AsString := Dados[I].Descricao;
      FMemTable.FieldByName('DATA_ENTRADA').AsDateTime := Dados[I].DataEntrada;
      FMemTable.FieldByName('QUANTIDADE_INICIAL').AsInteger := Dados[I].QuantidadeInicial;
      FMemTable.FieldByName('PESO_MEDIO_GERAL').AsFloat := Dados[I].PesoMedioGeral;
      FMemTable.Post;
    end;
  finally
    FMemTable.EnableControls;
  end;
end;

procedure TFrmLote.LimparCampos;
begin
  edtDescricao.Clear;
  edtQuantidadeInicial.Clear;
  dtpDataEntrada.Date := Date;

  if Showing and edtDescricao.CanFocus then
    edtDescricao.SetFocus;
end;

procedure TFrmLote.btnNovoClick(Sender: TObject);
begin
  LimparCampos;
end;

procedure TFrmLote.btnSalvarClick(Sender: TObject);
var
  Input: TCriarLoteInput;
begin
  try
    Input.Descricao := Trim(edtDescricao.Text);
    Input.DataEntrada := dtpDataEntrada.Date;
    Input.QuantidadeInicial := StrToInt(Trim(edtQuantidadeInicial.Text));

    FCriarLoteUseCase.Execute(Input);
    MessageDlg('Lote cadastrado com sucesso.', mtInformation, [mbOK], 0);
    LimparCampos;
    CarregarGrid;
  except
    on E: Exception do
      MessageDlg(E.Message, mtError, [mbOK], 0);
  end;
end;

procedure TFrmLote.edtQuantidadeInicialKeyPress(Sender: TObject; var Key: Char);
begin
  if not CharInSet(Key, ['0'..'9', #8]) then
    Key := #0;
end;

end.
