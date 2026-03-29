unit mAPI;

interface

uses
  SysUtils, Classes, Data.DB, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.SQLite,
  FireDAC.Phys.SQLiteDef, FireDAC.Stan.ExprFuncs, FireDAC.VCLUI.Wait,
  FireDAC.Comp.Client, FireDAC.DApt, Config, Services.Intf;

type
  /// <summary>
  /// Data module that implements authentication and data service interfaces
  /// </summary>
  TdmAPI = class(TDataModule, IAuthService, IDataService)
    conDatabase: TFDConnection;
  private
    FConfig: TAppConfig;
    procedure SetupConnection;
  public
    /// <summary>Creates a new data module instance with configuration</summary>
    /// <param name="AOwner">The owner component</param>
    /// <param name="AConfig">The application configuration</param>
    constructor Create(AOwner: TComponent; AConfig: TAppConfig); reintroduce;
    /// <summary>Verifies user credentials against the data store</summary>
    /// <param name="AUserName">The user's login name</param>
    /// <param name="APassword">The user's password</param>
    /// <returns>True if credentials are valid, False otherwise</returns>
    function Login(const AUserName, APassword: string): Boolean;
    /// <summary>Opens a SQL query and populates the dataset</summary>
    /// <param name="ADataSet">The dataset to populate</param>
    /// <param name="ASQL">The SQL query to execute</param>
    procedure OpenQuery(ADataSet: TDataSet; const ASQL: string);
    /// <summary>Executes a SQL command that doesn't return results</summary>
    /// <param name="ASQL">The SQL command to execute</param>
    /// <returns>Number of rows affected</returns>
    function ExecuteSQL(const ASQL: string): Integer;
    /// <summary>Tests the database connection</summary>
    /// <returns>True if connection is successful, False otherwise</returns>
    function TestConnection: Boolean;
  end;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

{ TdmAPI }

constructor TdmAPI.Create(AOwner: TComponent; AConfig: TAppConfig);
begin
  inherited Create(AOwner);
  FConfig := AConfig;
  SetupConnection;
end;

procedure TdmAPI.SetupConnection;
begin
  conDatabase.DriverName := FConfig.Database.DriverID;
  conDatabase.Params.Clear;
  
  if SameText(FConfig.Database.DriverID, 'SQLite') then
  begin
    conDatabase.Params.Add('Database=' + FConfig.Database.DatabasePath);
  end
  else
  begin
    if FConfig.Database.Server <> '' then
      conDatabase.Params.Add('Server=' + FConfig.Database.Server);
    if FConfig.Database.DatabasePath <> '' then
      conDatabase.Params.Add('Database=' + FConfig.Database.DatabasePath);
    if FConfig.Database.UserName <> '' then
      conDatabase.Params.Add('User_Name=' + FConfig.Database.UserName);
    if FConfig.Database.Password <> '' then
      conDatabase.Params.Add('Password=' + FConfig.Database.Password);
    if FConfig.Database.Port > 0 then
      conDatabase.Params.Add('Port=' + IntToStr(FConfig.Database.Port));
  end;
end;

function TdmAPI.Login(const AUserName, APassword: string): Boolean;
var
  qry: TFDQuery;
begin
  Result := False;
  qry := TFDQuery.Create(nil);
  try
    qry.Connection := conDatabase;
    qry.SQL.Text := 'SELECT COUNT(*) FROM Users WHERE UserName = :UserName AND Password = :Password';
    qry.ParamByName('UserName').AsString := AUserName;
    qry.ParamByName('Password').AsString := APassword;
    qry.Open;
    try
      Result := qry.Fields[0].AsInteger > 0;
    finally
      qry.Close;
    end;
  finally
    qry.Free;
  end;
end;

procedure TdmAPI.OpenQuery(ADataSet: TDataSet; const ASQL: string);
var
  qry: TFDQuery;
begin
  if not (ADataSet is TFDQuery) then
    raise Exception.Create('Dataset must be a TFDQuery');
  
  qry := TFDQuery(ADataSet);
  qry.Connection := conDatabase;
  qry.SQL.Text := ASQL;
  qry.Open;
end;

function TdmAPI.ExecuteSQL(const ASQL: string): Integer;
begin
  Result := conDatabase.ExecSQL(ASQL);
end;

function TdmAPI.TestConnection: Boolean;
begin
  try
    conDatabase.Open;
    conDatabase.Close;
    Result := True;
  except
    Result := False;
  end;
end;

end.
