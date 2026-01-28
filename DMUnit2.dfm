object DataModule2: TDataModule2
  Height = 480
  Width = 640
  object DataSource: TDataSource
    DataSet = Query
    Left = 200
    Top = 144
  end
  object Conexao: TFDConnection
    Params.Strings = (
      'Database=clientes'
      'User_Name=root'
      'DriverID=MySQL')
    Connected = True
    Left = 48
    Top = 48
  end
  object Query: TFDQuery
    Active = True
    Connection = Conexao
    SQL.Strings = (
      'SELECT * FROM cliente')
    Left = 184
    Top = 48
    ParamData = <
      item
        Name = 'pConsulta'
      end>
  end
end
