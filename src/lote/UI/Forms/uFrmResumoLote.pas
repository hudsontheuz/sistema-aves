unit uFrmResumoLote;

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
  uILoteRepository,
  uIPesagemRepository,
  uIMortalidadeRepository,
  uListarLotesUseCase,
  uObterResumoLoteUseCase;

type
  TFrmResumoLote = class(TForm)
    pnlTitulo: TPanel;
    lblTitulo: TLabel;
    pnlFiltro: TPanel;
    lblLote: TLabel;
    cbLote: TComboBox;
    pnlIndicador: TPanel;
    lblIndicador: TLabel;
    grdResumo: TDBGrid;
    procedure FormCreate(Sender: TObject);
    procedure cbLoteChange(Sender: TObject);
  private
    FLoteRepo: ILoteRepository;
    FPesagemRepo: IPesagemRepository;
    FMortalidadeRepo: IMortalidadeRepository;
    FListarLotesUseCase: TListarLotesUseCase;
    FResumoUseCase: TObterResumoLoteUseCase;
    FMemTable: TFDMemTable;
    FDataSource: TDataSource;
    procedure PrepararGrid;
    procedure CarregarLotes;
    procedure CarregarResumo(ALoteId: Integer);
  public
    destructor Destroy; override;
  end;

var
  FrmResumoLote: TFrmResumoLote;

implementation

{$R *.dfm}

uses
  uDatabaseDM,
  uLoteRepositoryFB,
  uPesagemRepositoryFB,
  uMortalidadeRepositoryFB,
  uListarLotesDTO,
  uResumoLoteDTO,
  uViewUtils;

procedure TFrmResumoLote.FormCreate(Sender: TObject);
begin
  FLoteRepo := TLoteRepositoryFB.Create(dmDatabase.Connection);
  FPesagemRepo := TPesagemRepositoryFB.Create(dmDatabase.Connection);
  FMortalidadeRepo := TMortalidadeRepositoryFB.Create(dmDatabase.Connection);
  FListarLotesUseCase := TListarLotesUseCase.Create(FLoteRepo);
  FResumoUseCase := TObterResumoLoteUseCase.Create(FLoteRepo, FPesagemRepo, FMortalidadeRepo);
  PrepararGrid;
  CarregarLotes;
end;

destructor TFrmResumoLote.Destroy;
begin
  FListarLotesUseCase.Free;
  FResumoUseCase.Free;
  inherited Destroy;
end;

procedure TFrmResumoLote.PrepararGrid;
begin
  FMemTable := TFDMemTable.Create(Self);
  FMemTable.FieldDefs.Add('DESCRICAO', ftString, 100);
  FMemTable.FieldDefs.Add('QUANTIDADE_INICIAL', ftInteger);
  FMemTable.FieldDefs.Add('PESO_MEDIO_GERAL', ftFloat);
  FMemTable.FieldDefs.Add('TOTAL_PESADO', ftInteger);
  FMemTable.FieldDefs.Add('TOTAL_MORTO', ftInteger);
  FMemTable.FieldDefs.Add('PERCENTUAL_MORTALIDADE', ftFloat);
  FMemTable.CreateDataSet;

  FDataSource := TDataSource.Create(Self);
  FDataSource.DataSet := FMemTable;
  grdResumo.DataSource := FDataSource;
end;

procedure TFrmResumoLote.CarregarLotes;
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

procedure TFrmResumoLote.CarregarResumo(ALoteId: Integer);
var
  Resumo: TResumoLoteOutput;
begin
  Resumo := FResumoUseCase.Execute(ALoteId);
  FMemTable.EmptyDataSet;
  FMemTable.Append;
  FMemTable.FieldByName('DESCRICAO').AsString := Resumo.Descricao;
  FMemTable.FieldByName('QUANTIDADE_INICIAL').AsInteger := Resumo.QuantidadeInicial;
  FMemTable.FieldByName('PESO_MEDIO_GERAL').AsFloat := Resumo.PesoMedioGeral;
  FMemTable.FieldByName('TOTAL_PESADO').AsInteger := Resumo.TotalPesado;
  FMemTable.FieldByName('TOTAL_MORTO').AsInteger := Resumo.TotalMorto;
  FMemTable.FieldByName('PERCENTUAL_MORTALIDADE').AsFloat := Resumo.PercentualMortalidade;
  FMemTable.Post;

  DefinirIndicador(pnlIndicador, lblIndicador,
    Resumo.IndicadorSaude, Resumo.PercentualMortalidade);
end;

procedure TFrmResumoLote.cbLoteChange(Sender: TObject);
var
  IdLote: Integer;
begin
  IdLote := ComboSelectedId(cbLote);
  if IdLote > 0 then
    CarregarResumo(IdLote)
  else
    FMemTable.EmptyDataSet;
end;

end.
