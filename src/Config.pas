unit Config;

interface

uses
  SysUtils, Classes, IniFiles;

type
  /// <summary>
  /// Database connection configuration parameters
  /// </summary>
  TDatabaseConfig = record
    /// <summary>Database driver identifier (e.g., SQLite, MSSQL)</summary>
    DriverID: string;
    /// <summary>Path to the database file or server address</summary>
    DatabasePath: string;
    /// <summary>Database user name</summary>
    UserName: string;
    /// <summary>Database password</summary>
    Password: string;
    /// <summary>Database server address (for client/server databases)</summary>
    Server: string;
    /// <summary>Database server port</summary>
    Port: Integer;
    /// <summary>Loads database configuration from an INI file</summary>
    /// <param name="AFileName">Path to the INI configuration file</param>
    procedure LoadFromIni(const AFileName: string);
  end;

  /// <summary>
  /// Application configuration manager
  /// </summary>
  TAppConfig = class(TObject)
  private
    FDatabase: TDatabaseConfig;
    FIniFileName: string;
  public
    /// <summary>Creates an application configuration instance</summary>
    /// <param name="AIniFileName">Path to the INI configuration file</param>
    constructor Create(const AIniFileName: string);
    /// <summary>Reloads configuration from the INI file</summary>
    procedure Reload;
    /// <summary>Gets the database configuration</summary>
    property Database: TDatabaseConfig read FDatabase;
    /// <summary>Gets the INI file name</summary>
    property IniFileName: string read FIniFileName;
  end;

implementation

{ TDatabaseConfig }

procedure TDatabaseConfig.LoadFromIni(const AFileName: string);
var
  Ini: TIniFile;
begin
  Ini := TIniFile.Create(AFileName);
  try
    DriverID := Ini.ReadString('Database', 'DriverID', 'SQLite');
    DatabasePath := Ini.ReadString('Database', 'DatabasePath', '');
    UserName := Ini.ReadString('Database', 'UserName', '');
    Password := Ini.ReadString('Database', 'Password', '');
    Server := Ini.ReadString('Database', 'Server', '');
    Port := Ini.ReadInteger('Database', 'Port', 0);
  finally
    Ini.Free;
  end;
end;

{ TAppConfig }

constructor TAppConfig.Create(const AIniFileName: string);
begin
  inherited Create;
  FIniFileName := AIniFileName;
  Reload;
end;

procedure TAppConfig.Reload;
begin
  FDatabase.LoadFromIni(FIniFileName);
end;

end.
