object FireDacFirebird3Connection: TFireDacFirebird3Connection
  OldCreateOrder = True
  Height = 198
  Width = 282
  object Connection: TFDConnection
    Params.Strings = (
      'Database=C:\Trabalho\#apoio\delphi\Projeto\banco\BANCO.FDB'
      'User_Name=SYSDBA'
      'Password=masterkey'
      'DriverID=FB')
    Left = 14
    Top = 7
  end
  object AurConexao: TAureliusConnection
    AdapterName = 'FireDac'
    AdaptedConnection = Connection
    SQLDialect = 'Firebird3'
    Left = 21
    Top = 56
  end
  object FDPhysFBDriverLink1: TFDPhysFBDriverLink
    VendorLib = 'C:\Trabalho\#apoio\bd\firebird\fbclient.dll'
    Left = 140
    Top = 35
  end
  object Manager: TAureliusManager
    Connection = AurConexao
    Left = 21
    Top = 112
  end
end
