object FrmPesagem: TFrmPesagem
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
      Width = 194
      Height = 25
      Caption = 'Lan'#231'amento de Pesagem'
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
    object lblDataPesagem: TLabel
      Left = 24
      Top = 88
      Width = 88
      Height = 15
      Caption = 'Data da pesagem'
    end
    object dtpDataPesagem: TDateTimePicker
      Left = 24
      Top = 109
      Width = 313
      Height = 23
      Date = 46058.000000000000000000
      Time = 0.000000000000000000
      TabOrder = 1
    end
    object lblQuantidadePesada: TLabel
      Left = 24
      Top = 152
      Width = 102
      Height = 15
      Caption = 'Quantidade pesada'
    end
    object edtQuantidadePesada: TEdit
      Left = 24
      Top = 173
      Width = 313
      Height = 23
      TabOrder = 2
      OnKeyPress = edtQuantidadePesadaKeyPress
    end
    object lblPesoMedio: TLabel
      Left = 24
      Top = 216
      Width = 64
      Height = 15
      Caption = 'Peso m'#233'dio'
    end
    object edtPesoMedio: TEdit
      Left = 24
      Top = 237
      Width = 313
      Height = 23
      TabOrder = 3
      OnKeyPress = edtPesoMedioKeyPress
    end
    object btnSalvar: TButton
      Left = 217
      Top = 288
      Width = 120
      Height = 40
      Caption = 'Salvar pesagem'
      TabOrder = 4
      OnClick = btnSalvarClick
    end
    object lblPesoMedioAtual: TLabel
      Left = 24
      Top = 352
      Width = 152
      Height = 15
      Caption = 'Peso m'#233'dio geral atual: 0,00'
    end
  end
  object grdPesagens: TDBGrid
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
