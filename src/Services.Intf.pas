unit Services.Intf;

interface

uses
  Data.DB;

type
  /// <summary>
  /// Authentication service interface for user login verification
  /// </summary>
  IAuthService = interface
    ['{E8A7B1D5-7F1A-4F3A-9B5D-8C6E2F1A3B4D}']
    /// <summary>
    /// Verifies user credentials against the data store
    /// </summary>
    /// <param name="AUserName">The user's login name</param>
    /// <param name="APassword">The user's password</param>
    /// <returns>True if credentials are valid, False otherwise</returns>
    function Login(const AUserName, APassword: string): Boolean;
  end;

  /// <summary>
  /// Data service interface for database operations
  /// </summary>
  IDataService = interface
    ['{F9B8C2E6-8A2B-5A4B-0C6E-9D7F3A2B4C5E}']
    /// <summary>
    /// Opens a SQL query and populates the dataset
    /// </summary>
    /// <param name="ADataSet">The dataset to populate</param>
    /// <param name="ASQL">The SQL query to execute</param>
    procedure OpenQuery(ADataSet: TDataSet; const ASQL: string);
    /// <summary>
    /// Executes a SQL command that doesn't return results
    /// </summary>
    /// <param name="ASQL">The SQL command to execute</param>
    /// <returns>Number of rows affected</returns>
    function ExecuteSQL(const ASQL: string): Integer;
    /// <summary>
    /// Tests the database connection
    /// </summary>
    /// <returns>True if connection is successful, False otherwise</returns>
    function TestConnection: Boolean;
  end;

implementation

end.
