unit uViewUtils;

interface

uses
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  Vcl.Graphics,
  System.SysUtils,
  Vcl.Controls,
  uLoteIndicadorSaude;

procedure PopularComboLote(ACombo: TComboBox; const ALoteId: Integer;
  const ADescricao: string);
function ComboSelectedId(ACombo: TComboBox): Integer;
procedure DefinirIndicador(APanel: TPanel; ALabel: TLabel;
  const AIndicador: TIndicadorSaudeLote; const APercentual: Double);

implementation

procedure PopularComboLote(ACombo: TComboBox; const ALoteId: Integer;
  const ADescricao: string);
begin
  ACombo.Items.AddObject(Format('%d - %s', [ALoteId, ADescricao]),
    TObject(NativeInt(ALoteId)));
end;

function ComboSelectedId(ACombo: TComboBox): Integer;
begin
  Result := 0;
  if ACombo.ItemIndex < 0 then
    Exit;

  Result := Integer(NativeInt(ACombo.Items.Objects[ACombo.ItemIndex]));
end;

procedure DefinirIndicador(APanel: TPanel; ALabel: TLabel;
  const AIndicador: TIndicadorSaudeLote; const APercentual: Double);
begin
  APanel.ParentBackground := False;
  case AIndicador of
    islVerde: APanel.Color := clGreen;
    islAmarelo: APanel.Color := clYellow;
    islVermelho: APanel.Color := clRed;
  end;

  ALabel.Caption := FormatFloat('0.00', APercentual) + '% - ' +
    IndicadorSaudeToString(AIndicador);
end;

end.
