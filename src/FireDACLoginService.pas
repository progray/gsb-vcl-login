{-----------------------------------------------------------------------------
  Unit      : FireDACLoginService
  Author    : Developer
  Date      : 2026-03-29
  Desc      : FireDAC implementation of ILoginService interface
  Version   : 1.0
-----------------------------------------------------------------------------}
unit FireDACLoginService;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.Stan.Param, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.FB,
  FireDAC.Phys.FBDef, FireDAC.VCLUI.Wait, Data.DB, FireDAC.Comp.Client,
  Interfaces;

type
  /// <summary>
  ///   FireDAC implementation of the login service
  /// </summary>
  /// <remarks>
  ///   This class implements ILoginService using FireDAC for database access.
  ///   It follows the interface contract and can be easily replaced with other implementations.
  /// </remarks>
  TFireDACLoginService = class(TInterfacedObject, ILoginService)
  private
    FConnection: TFDConnection;
  public
    /// <summary>
    ///   Constructor for TFireDACLoginService
    /// </summary>
    /// <param name="AConnection">
    ///   The FireDAC connection to use for database access
    /// </param>
    constructor Create(AConnection: TFDConnection);

    /// <summary>
    ///   Destructor for TFireDACLoginService
    /// </summary>
    destructor Destroy; override;

    /// <summary>
    ///   Authenticates a user with the given credentials
    /// </summary>
    /// <param name="AUserName">
    ///   The username to authenticate
    /// </param>
    /// <param name="APassword">
    ///   The password to verify
    /// </param>
    /// <returns>
    ///   True if authentication succeeds, False otherwise
    /// </returns>
    function Login(AUserName: string; APassword: string): Boolean;
  end;

implementation

{ TFireDACLoginService }

constructor TFireDACLoginService.Create(AConnection: TFDConnection);
begin
  inherited Create;
  FConnection := AConnection;
end;

destructor TFireDACLoginService.Destroy;
begin
  // We don't free the connection here as it's owned by the caller
  inherited;
end;

function TFireDACLoginService.Login(AUserName, APassword: string): Boolean;
var
  fdQuery: TFDQuery;
begin
  fdQuery := TFDQuery.Create(nil);
  try
    try
      fdQuery.Connection := FConnection;
      fdQuery.SQL.Text :=
        'SELECT' + #13#10 +
        '  SUSR.*' + #13#10 +
        'FROM SUSR' + #13#10 +
        'WHERE SUSR.KODE = :KODE AND' + #13#10 +
        '      SUSR.SANDI = :SANDI';
      fdQuery.ParamByName('KODE').AsString := AUserName;
      fdQuery.ParamByName('SANDI').AsString := APassword;
      fdQuery.Open;
      Result := fdQuery.RecordCount > 0;
    except
      on E: Exception do
      begin
        // Log the exception here if needed
        Result := False;
      end;
    end;
  finally
    fdQuery.Free;
  end;
end;

end.