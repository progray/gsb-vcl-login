program AppsLogin;

uses
  Vcl.Forms,
  vCl.Dialogs,
  uMain in 'src\uMain.pas' {frmMain},
  uLogin in 'src\uLogin.pas' {frmLogin},
  mAPI in 'src\mAPI.pas' {dmAPI: TDataModule},
  Services.Intf in 'src\Services.Intf.pas',
  Config in 'src\Config.pas',
  Vcl.Themes,
  Vcl.Styles,
  System.SysUtils;

{$R *.res}

var
  AppConfig: TAppConfig;
  dmAPI: TdmAPI;
  AuthService: IAuthService;
  DataService: IDataService;
  frmMain: TfrmMain;
  frmLogin: TfrmLogin;

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.ShowMainForm := False;
  TStyleManager.TrySetStyle('Puerto Rico');
  
  try
    AppConfig := TAppConfig.Create(ExtractFilePath(ParamStr(0)) + 'app.ini');
    try
      dmAPI := TdmAPI.Create(nil, AppConfig);
      try
        AuthService := dmAPI as IAuthService;
        DataService := dmAPI as IDataService;
        
        frmMain := TfrmMain.Create(nil, DataService);
        try
          frmLogin := TfrmLogin.Create(nil, AuthService);
          try
            Application.Run;
          finally
            frmLogin.Free;
          end;
        finally
          frmMain.Free;
        end;
      finally
        dmAPI.Free;
      end;
    finally
      AppConfig.Free;
    end;
  except
    on E: Exception do
    begin
      ShowMessage('程序初始化失败: ' + E.Message);
    end;
  end;
end.
