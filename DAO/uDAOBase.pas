unit uDAOBase;

interface

uses
  System.SysUtils,
  Data.DB,
  FireDAC.Comp.Client,
  uConnection;

type
  TDAOBase = class
  private
    FQuery: TFDQuery;

  protected
    property Query: TFDQuery read FQuery;

    procedure SetSQL(const ASQL: String);

    procedure Open;
    procedure ExecSQL;
    procedure Param(const AName: string; const AValue: Variant);
    procedure StartTransaction;
    procedure Commit;
    procedure Rollback;

  public
    constructor Create;
    destructor Destroy; override;

    function DataSet: TDataSet;

  end;

implementation

{ TDAOBase }

constructor TDAOBase.Create;
begin
  inherited Create;

  TConnection.GetInstance.Connect;

  FQuery := TFDQuery.Create(nil);
  FQuery.Connection := TConnection.GetInstance.Connection;
end;

destructor TDAOBase.Destroy;
begin
  FreeAndNil(FQuery);
  inherited;
end;

procedure TDAOBase.SetSQL(const ASQL: String);
begin
  FQuery.Close;
  FQuery.SQL.Clear;
  FQuery.SQL.Text := ASQL;
end;

procedure TDAOBase.Open;
begin
  FQuery.Open;
end;

procedure TDAOBase.Param(const AName: string; const AValue: Variant);
begin
  Query.ParamByName(AName).Value := AValue;
end;

procedure TDAOBase.ExecSQL;
begin
  FQuery.ExecSQL;
end;

procedure TDAOBase.StartTransaction;
begin
  if not TConnection.GetInstance.Connection.InTransaction then
    TConnection.GetInstance.Connection.StartTransaction;
end;

procedure TDAOBase.Commit;
begin
  if TConnection.GetInstance.Connection.InTransaction then
    TConnection.GetInstance.Connection.Commit;
end;

procedure TDAOBase.Rollback;
begin
  if TConnection.GetInstance.Connection.InTransaction then
    TConnection.GetInstance.Connection.Rollback;
end;

function TDAOBase.DataSet: TDataSet;
begin
  Result := FQuery;
end;

end.
