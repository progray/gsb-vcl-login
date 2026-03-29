{-----------------------------------------------------------------------------
  Unit      : ConfigService
  Author    : Developer
  Date      : 2026-03-29
  Desc      : Configuration service implementation
  Version   : 1.0
-----------------------------------------------------------------------------}
unit ConfigService;

interface

uses
  System.SysUtils, System.Classes, System.IniFiles, Interfaces;

type
  /// <summary>
  ///   Implementation of IConfigService using INI files
  /// </summary>
  TIniConfigService = class(TInterfacedObject, IConfigService)
  private
    FIniFile: TIniFile;
  public
    /// <summary>
    ///   Constructor for TIniConfigService
    /// </summary>
    /// <param name="AIniFileName">
    ///   The name of the INI file to use (default: 'Config.ini')
    /// </param>
    constructor Create(const AIniFileName: string = 'Config.ini');

    /// <summary>
    ///   Destructor for TIniConfigService
    /// </summary>
    destructor Destroy; override;

    /// <summary>
    ///   Retrieves a configuration value by key
    /// </summary>
    /// <param name="AKey">
    ///   The configuration key to look up
    /// </param>
    /// <param name="ADefault">
    ///   The default value if the key is not found
    /// </param>
    /// <returns>
    ///   The configuration value or default
    /// </returns>
    function GetValue(const AKey: string; const ADefault: string = ''): string;
  end;

implementation

{ TIniConfigService }

constructor TIniConfigService.Create(const AIniFileName: string);
var
  LFileName: string;
begin
  inherited Create;
  LFileName := ExtractFilePath(ParamStr(0)) + AIniFileName;
  FIniFile := TIniFile.Create(LFileName);
end;

destructor TIniConfigService.Destroy;
begin
  FIniFile.Free;
  inherited;
end;

function TIniConfigService.GetValue(const AKey: string; const ADefault: string): string;
begin
  // Split key into section and value (format: Section.Key)
  var LSection := 'Database';
  var LKey := AKey;
  var LDotPos := Pos('.', AKey);
  if LDotPos > 0 then
  begin
    LSection := Copy(AKey, 1, LDotPos - 1);
    LKey := Copy(AKey, LDotPos + 1, MaxInt);
  end;
  
  Result := FIniFile.ReadString(LSection, LKey, ADefault);
end;

end.