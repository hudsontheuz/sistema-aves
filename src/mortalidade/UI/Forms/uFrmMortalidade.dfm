object FrmMortalidade: TFrmMortalidade
  Left = 0
  Top = 0
  BorderStyle = bsNone
  ClientHeight = 648
  ClientWidth = 980
  Color = clWhite
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnCreate = FormCreate
  TextHeight = 15
  object pnlTitulo: TPanel
    Left = 0
    Top = 0
    Width = 980
    Height = 64
    Align = alTop
    BevelOuter = bvNone
    Color = 15461355
    ParentBackground = False
    TabOrder = 0
    object lblTitulo: TLabel
      Left = 24
      Top = 20
      Width = 225
      Height = 25
      Caption = 'Lan'#231'amento de Mortalidade'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 2302755
      Font.Height = -19
      Font.Name = 'Segoe UI Semibold'
      Font.Style = []
      ParentFont = False
    end
  end
  object pnlFormulario: TPanel
    Left = 0
    Top = 64
    Width = 360
    Height = 584
    Align = alLeft
    BevelOuter = bvNone
    TabOrder = 1
    object lblLote: TLabel
      Left = 24
      Top = 24
      Width = 23
      Height = 15
      Caption = 'Lote'
    end
    object cbLote: TComboBox
      Left = 24
      Top = 45
      Width = 313
      Height = 23
      Style = csDropDownList
      TabOrder = 0
      OnChange = cbLoteChange
    end
    object lblDataMortalidade: TLabel
      Left = 24
      Top = 88
      Width = 104
      Height = 15
      Caption = 'Data da mortalidade'
    end
    object dtpDataMortalidade: TDateTimePicker
      Left = 24
      Top = 109
      Width = 313
      Height = 23
      Date = 46058.000000000000000000
      Time = 0.000000000000000000
      TabOrder = 1
    end
    object lblQuantidadeMorta: TLabel
      Left = 24
      Top = 152
      Width = 97
      Height = 15
      Caption = 'Quantidade morta'
    end
    object edtQuantidadeMorta: TEdit
      Left = 24
      Top = 173
      Width = 313
      Height = 23
      TabOrder = 2
      OnKeyPress = edtQuantidadeMortaKeyPress
    end
    object lblObservacao: TLabel
      Left = 24
      Top = 216
      Width = 67
      Height = 15
      Caption = 'Observa'#231#227'o'
    end
    object edtObservacao: TEdit
      Left = 24
      Top = 237
      Width = 313
      Height = 23
      TabOrder = 3
    end
    object btnSalvar: TButton
      Left = 217
      Top = 288
      Width = 120
      Height = 40
      Caption = 'Salvar mortalidade'
      TabOrder = 4
      OnClick = btnSalvarClick
    end
    object pnlIndicador: TPanel
      Left = 24
      Top = 360
      Width = 56
      Height = 56
      TabOrder = 5
    end
    object lblIndicador: TLabel
      Left = 96
      Top = 380
      Width = 195
      Height = 15
      Caption = 'Selecione um lote para ver o indicador'
    end
  end
  object grdMortalidade: TDBGrid
    Left = 360
    Top = 64
    Width = 620
    Height = 584
    Align = alClient
    BorderStyle = bsNone
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
  end
end
