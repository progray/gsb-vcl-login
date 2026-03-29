{-----------------------------------------------------------------------------
  Unit      : Interfaces
  Author    : Developer
  Date      : 2026-03-29
  Desc      : Contains all interface definitions for dependency injection
  Version   : 1.0
-----------------------------------------------------------------------------}
unit Interfaces;

interface

type
  /// <summary>
  ///   Interface for login service
  /// </summary>
  /// <remarks>
  ///   This interface defines the contract for user authentication.
  ///   Any implementation of this interface can be used for login,
  ///   allowing for easy switching between different storage backends.
  /// </remarks>
  ILoginService = interface
    ['{B7F8F8C9-6C2B-4C7A-9F1D-8E3C4A6B2D1E}']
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

  /// <summary>
  ///   Interface for configuration service
  /// </summary>
  IConfigService = interface
    ['{A8C9D7E8-5B1A-3F6A-8E0C-7D2B5C8A4F3E}']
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

end.