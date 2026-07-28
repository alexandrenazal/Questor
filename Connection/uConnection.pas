unit uConnection;

interface

uses
  System.SysUtils,
  FireDAC.Comp.Client,
  FireDAC.Stan.Def,
  FireDAC.Stan.Async,
  FireDAC.DApt,
  FireDAC.Phys,
  FireDAC.Phys.FB,
  FireDAC.Phys.FBDef,
  FireDAC.Stan.Intf,
  FireDAC.Stan.Option,
  FireDAC.UI.Intf,
  FireDAC.VCLUI.Wait,
  FireDAC.Stan.Pool,
  FireDAC.Phys.IBBase,dialogs;

type
  TConnection = class
  private
    class var FInstance: TConnection;

  private
    FConnection: TFDConnection;

    constructor CreatePrivate;

  public
    destructor Destroy; override;

    class function GetInstance: TConnection;

    procedure Connect;
    procedure Disconnect;

    property Connection: TFDConnection read FConnection;
  end;

implementation

{ TConnection }

constructor TConnection.CreatePrivate;
begin
  inherited Create;

  FConnection := TFDConnection.Create(nil);

  FConnection.LoginPrompt := False;

  FConnection.Params.Clear;
  FConnection.Params.DriverID := 'FB';

  FConnection.Params.Database :=
      'C:\SISFONTES\QuestorTeste\BD\QUESTOR.FDB';

  FConnection.Params.UserName := 'SYSDBA';
  FConnection.Params.Password := 'masterkey';
  FConnection.Params.Add('Server=localhost');
  FConnection.Params.Add('Port=3050');
  FConnection.Params.Add('CharacterSet=UTF8');
end;

destructor TConnection.Destroy;
begin
  FConnection.Free;
  inherited;
end;

procedure TConnection.Connect;
begin
  try
    if not FConnection.Connected then
      FConnection.Connected := True;
  except
    on E: Exception do
      ShowMessage(E.ClassName + sLineBreak + E.Message);
  end;
end;

procedure TConnection.Disconnect;
begin
  if FConnection.Connected then
    FConnection.Connected := False;
end;

class function TConnection.GetInstance: TConnection;
begin
  if FInstance = nil then
    FInstance := TConnection.CreatePrivate;

  Result := FInstance;
end;

initialization

finalization
  TConnection.FInstance.Free;

end.
