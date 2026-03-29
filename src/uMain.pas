unit uMain;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Grids,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Buttons, Vcl.Bind.Navigator, Vcl.DBGrids, Vcl.DBCtrls,
  Services.Intf, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt;

type
  /// <summary>
  /// Main application form for data display and management
  /// </summary>
  TfrmMain = class(TForm)
    fdqry1: TFDQuery;
    dbgrd1: TDBGrid;
    dbnvgr1: TDBNavigator;
    ds1: TDataSource;
    /// <summary>Handles form show event to load initial data</summary>
    procedure FormShow(Sender: TObject);
  private
    FDataService: IDataService;
  public
    /// <summary>Creates a main form with data service</summary>
    /// <param name="AOwner">The owner component</param>
    /// <param name="ADataService">The data service interface</param>
    constructor Create(AOwner: TComponent; ADataService: IDataService); reintroduce;
  end;

var
  frmMain: TfrmMain;

implementation

{$R *.dfm}

constructor TfrmMain.Create(AOwner: TComponent; ADataService: IDataService);
begin
  inherited Create(AOwner);
  FDataService := ADataService;
end;

procedure TfrmMain.FormShow(Sender: TObject);
begin
  try
    FDataService.OpenQuery(fdqry1, fdqry1.SQL.Text);
  except
    on E: Exception do
    begin
      ShowMessage('加载数据失败: ' + E.Message);
    end;
  end;
end;

end.
