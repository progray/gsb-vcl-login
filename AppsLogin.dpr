program AppsLogin;

uses
  System.SysUtils,
  Vcl.Forms,
  Vcl.Dialogs,
  uMain in 'src\uMain.pas' {frmMain},
  uLogin in 'src\uLogin.pas' {frmLogin},
  Interfaces in 'src\Interfaces.pas',
  FireDACLoginService in 'src\FireDACLoginService.pas',
  ConfigService in 'src\ConfigService.pas',
  FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.FB,
  FireDAC.Phys.FBDef, FireDAC.VCLUI.Wait, Data.DB, FireDAC.Comp.Client,
  Vcl.Themes,
  Vcl.Styles;

{$R *.res}

var
  Connection: TFDConnection;
  ConfigService: IConfigService;
  LoginService: ILoginService;
  LoginForm: TfrmLogin;

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.ShowMainForm := False;
  TStyleManager.TrySetStyle('Puerto Rico');
  
  // Create main form first
  Application.CreateForm(TfrmMain, frmMain);
  
  try
    // Initialize configuration service
    ConfigService := TIniConfigService.Create('Config.ini');
    
    // Create database connection
    Connection := TFDConnection.Create(nil);
    try
      Connection.DriverName := 'FB';
      Connection.Params.Database := ConfigService.GetValue('Database.Path', 'Test.fdb');
      Connection.Params.UserName := ConfigService.GetValue('Database.UserName', 'sysdba');
      Connection.Params.Password := ConfigService.GetValue('Database.Password', 'masterkey');
      Connection.Connected := True;
      
      // Create login service
      LoginService := TFireDACLoginService.Create(Connection);
      
      // Create login form with dependency injection
      LoginForm := TfrmLogin.Create(nil, LoginService);
      try
        LoginForm.ShowModal;
      finally
        LoginForm.Free;
      end;
    finally
      Connection.Free;
    end;
  except
    on E: Exception do
    begin
      ShowMessage('Application initialization error: ' + E.Message);
      Application.Terminate;
    end;
  end;
  
  Application.Run;
end.
