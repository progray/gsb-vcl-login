object dmAPI: TdmAPI
  OldCreateOrder = False
  Height = 184
  Width = 205
  object conDatabase: TFDConnection
    Params.Strings = (
      'Pooled=False'
      'User_Name=sysdba'
      'Password=masterkey'
      'DriverID=FB')
    LoginPrompt = False
    Left = 61
    Top = 48
  end
end
