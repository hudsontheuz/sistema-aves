object FrmLote: TFrmLote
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
      Width = 189
      Height = 25
      Caption = 'Cadastro de Lotes de Aves'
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
    Color = clWhite
    ParentBackground = False
    TabOrder = 1
    object lblDescricao: TLabel
      Left = 24
      Top = 24
      Width = 53
      Height = 15
      Caption = 'Descri'#231#227'o'
    end
    object edtDescricao: TEdit
      Left = 24
      Top = 45
      Width = 313
      Height = 23
      TabOrder = 0
    end
    object lblDataEntrada: TLabel
      Left = 24
      Top = 88
      Width = 80
      Height = 15
      Caption = 'Data de entrada'
    end
    object dtpDataEntrada: TDateTimePicker
      Left = 24
      Top = 109
      Width = 313
      Height = 23
      Date = 46058.000000000000000000
      Time = 0.000000000000000000
      TabOrder = 1
    end
    object lblQuantidadeInicial: TLabel
      Left = 24
      Top = 152
      Width = 92
      Height = 15
      Caption = 'Quantidade inicial'
    end
    object edtQuantidadeInicial: TEdit
      Left = 24
      Top = 173
      Width = 313
      Height = 23
      TabOrder = 2
      OnKeyPress = edtQuantidadeInicialKeyPress
    end
    object btnNovo: TButton
      Left = 24
      Top = 224
      Width = 120
      Height = 40
      Caption = 'Novo'
      TabOrder = 3
      OnClick = btnNovoClick
    end
    object btnSalvar: TButton
      Left = 217
      Top = 224
      Width = 120
      Height = 40
      Caption = 'Salvar lote'
      TabOrder = 4
      OnClick = btnSalvarClick
    end
  end
  object grdLotes: TDBGrid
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
