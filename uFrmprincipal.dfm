object FrmPrincipal: TFrmPrincipal
  Left = 0
  Top = 0
  Caption = 'Formul'#225'rio Principal'
  ClientHeight = 441
  ClientWidth = 624
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object btnInserirClientes: TButton
    Left = 56
    Top = 64
    Width = 153
    Height = 25
    Caption = 'Inserir Clientes'
    TabOrder = 0
    OnClick = btnInserirClientesClick
  end
  object BtnInserirCarros: TButton
    Left = 56
    Top = 95
    Width = 153
    Height = 25
    Caption = 'Inserir Carros'
    TabOrder = 1
    OnClick = BtnInserirCarrosClick
  end
  object BtnInserirVandas: TButton
    Left = 56
    Top = 126
    Width = 153
    Height = 25
    Caption = 'Inserir Vendas'
    TabOrder = 2
    OnClick = BtnInserirVandasClick
  end
end
