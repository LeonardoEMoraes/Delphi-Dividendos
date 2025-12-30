object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 631
  ClientWidth = 795
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 8
    Top = 8
    Width = 74
    Height = 13
    Caption = 'C'#243'digo da a'#231#227'o'
  end
  object Memo1: TMemo
    Left = 8
    Top = 54
    Width = 780
    Height = 137
    Lines.Strings = (
      'Memo1')
    TabOrder = 0
  end
  object DBGrid1: TDBGrid
    Left = 8
    Top = 197
    Width = 780
    Height = 410
    DataSource = DataSource1
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'datacom'
        Title.Caption = 'DATA COM'
        Width = 156
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'datapagamento'
        Title.Caption = 'DATA DE PAGAMENTO'
        Width = 144
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'dividendos'
        Title.Caption = 'DIVIDENDOS E JCP'
        Width = 184
        Visible = True
      end>
  end
  object Button1: TButton
    Left = 135
    Top = 23
    Width = 75
    Height = 25
    Caption = 'Bucar'
    TabOrder = 2
    OnClick = Button1Click
  end
  object edCodigoAcao: TEdit
    Left = 8
    Top = 27
    Width = 121
    Height = 21
    TabOrder = 3
  end
  object ClientDataSet1: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 576
    Top = 200
    object ClientDataSet1datacom: TDateTimeField
      FieldName = 'datacom'
    end
    object ClientDataSet1datapagamento: TDateTimeField
      FieldName = 'datapagamento'
    end
    object ClientDataSet1dividendos: TFloatField
      FieldName = 'dividendos'
    end
  end
  object DataSource1: TDataSource
    DataSet = ClientDataSet1
    Left = 584
    Top = 288
  end
end
