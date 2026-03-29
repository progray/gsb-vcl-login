{-----------------------------------------------------------------------------
  Procedure : uLogin
  Author    : Developer
  Date      : 05 Jan 2021
  Arguments :
  Result    :
  Desc      :
  Version   :
  Reference :
  CallBy    :
-----------------------------------------------------------------------------}
unit uLogin;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls,
  Vcl.Imaging.jpeg, Services.Intf;

type
  /// <summary>
  /// Login form for user authentication
  /// </summary>
  TfrmLogin = class(TForm)
    pnlLogo: TPanel;
    pnlLogin: TPanel;
    imgLogo: TImage;
    edtUsername: TEdit;
    btnLogin: TButton;
    btndtPassword: TButtonedEdit;
    /// <summary>Handles login button click event</summary>
    procedure btnLoginClick(Sender: TObject);
    /// <summary>Handles form close event</summary>
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    /// <summary>Handles key down event for keyboard shortcuts</summary>
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    FAuthService: IAuthService;
  public
    /// <summary>Creates a login form with authentication service</summary>
    /// <param name="AOwner">The owner component</param>
    /// <param name="AAuthService">The authentication service interface</param>
    constructor Create(AOwner: TComponent; AAuthService: IAuthService); reintroduce;
  end;

var
  frmLogin: TfrmLogin;

implementation

{$R *.dfm}

constructor TfrmLogin.Create(AOwner: TComponent; AAuthService: IAuthService);
begin
  inherited Create(AOwner);
  FAuthService := AAuthService;
end;

procedure TfrmLogin.btnLoginClick(Sender: TObject);
begin
  try
    if FAuthService.Login(
      edtUsername.Text,
      btndtPassword.Text
    ) then
    begin
      Application.MainForm.Show;
      Self.Tag := 1;
      Close;
    end
    else
    begin
      ShowMessage('Wrong user name or password. Please Try Again!!');
    end;
  except
    on E: Exception do
    begin
      ShowMessage('Login error: ' + E.Message);
    end;
  end;
end;

procedure TfrmLogin.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if Self.Tag = 0 then
  begin
    Application.MainForm.Close;
  end;
  begin
    Action := caFree;
  end;
end;

procedure TfrmLogin.FormKeyDown(Sender: TObject; var Key: Word; Shift:
    TShiftState);
begin
  if key = VK_ESCAPE then
  begin
    Close;
  end
  else
  if key = VK_RETURN then
  begin
    if ActiveControl is TCustomEdit then
    begin
      SelectNext(ActiveControl ,True,True);
    end;
  end;
end;

end.

