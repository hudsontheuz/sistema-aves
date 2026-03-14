object FrmMain: TFrmMain
  Left = 0
  Top = 0
  Caption = 'Hudsoft | Inovando sua gest'#227'o'
  ClientHeight = 720
  ClientWidth = 1200
  Color = clWhite
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnCreate = FormCreate
  TextHeight = 15
  object pnlMenu: TPanel
    Left = 0
    Top = 72
    Width = 220
    Height = 648
    Align = alLeft
    BevelOuter = bvNone
    Color = 2500134
    ParentBackground = False
    TabOrder = 0
    object lblTitulo: TLabel
      Left = 24
      Top = 24
      Width = 150
      Height = 30
      Caption = 'Hudsoft Avi'#225'rio'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -21
      Font.Name = 'Segoe UI Semibold'
      Font.Style = []
      ParentFont = False
    end
    object lblSubtitulo: TLabel
      Left = 24
      Top = 58
      Width = 144
      Height = 15
      Caption = 'Controle de lotes, pesagem'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object btnLotes: TButton
      Left = 24
      Top = 128
      Width = 172
      Height = 41
      Caption = 'Cadastro de Lotes'
      TabOrder = 0
      OnClick = btnLotesClick
    end
    object btnPesagens: TButton
      Left = 24
      Top = 184
      Width = 172
      Height = 41
      Caption = 'Lan'#231'amento de Pesagem'
      TabOrder = 1
      OnClick = btnPesagensClick
    end
    object btnMortalidade: TButton
      Left = 24
      Top = 240
      Width = 172
      Height = 41
      Caption = 'Lan'#231'amento de Mortalidade'
      TabOrder = 2
      OnClick = btnMortalidadeClick
    end
    object btnResumo: TButton
      Left = 24
      Top = 296
      Width = 172
      Height = 41
      Caption = 'Resumo do Lote'
      TabOrder = 3
      OnClick = btnResumoClick
    end
  end
  object pnlHeader: TPanel
    Left = 0
    Top = 0
    Width = 1200
    Height = 72
    Align = alTop
    BevelOuter = bvNone
    Color = 15790320
    ParentBackground = False
    TabOrder = 1
  end
  object pnlContainer: TPanel
    Left = 220
    Top = 72
    Width = 980
    Height = 648
    Align = alClient
    BevelOuter = bvNone
    Color = clWhite
    ParentBackground = False
    TabOrder = 2
  end
end
