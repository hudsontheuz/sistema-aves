object FrmResumoLote: TFrmResumoLote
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
      Width = 130
      Height = 25
      Caption = 'Resumo do Lote'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 2302755
      Font.Height = -19
      Font.Name = 'Segoe UI Semibold'
      Font.Style = []
      ParentFont = False
    end
  end
  object pnlFiltro: TPanel
    Left = 0
    Top = 64
    Width = 980
    Height = 104
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 1
    object lblLote: TLabel
      Left = 24
      Top = 16
      Width = 23
      Height = 15
      Caption = 'Lote'
    end
    object cbLote: TComboBox
      Left = 24
      Top = 37
      Width = 273
      Height = 23
      Style = csDropDownList
      TabOrder = 0
      OnChange = cbLoteChange
    end
    object pnlIndicador: TPanel
      Left = 336
      Top = 24
      Width = 56
      Height = 56
      TabOrder = 1
    end
    object lblIndicador: TLabel
      Left = 408
      Top = 44
      Width = 151
      Height = 15
      Caption = 'Selecione um lote para resumo'
    end
  end
  object grdResumo: TDBGrid
    Left = 0
    Top = 168
    Width = 980
    Height = 480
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
