unit uvenda;

interface

type
  TVenda = class
  private
    FId: Integer;
    FCliente: Integer;
    FCarro: Integer;
    FDataVenda: TDate;
    FValor: Double;
  public

    constructor Create;
    destructor Destroy; override;
    procedure Clear;

    property Id: Integer read FId write FId;
    property Cliente: Integer read FCliente write FCliente;
    property Carro: Integer read FCarro write FCarro;
    property DataVenda: TDate read FDataVenda write FDataVenda;
    property Valor: Double read FValor write FValor;
  end;

implementation

{ Tvenda }

constructor TVenda.Create;
begin
  inherited Create;
  Clear;
end;

destructor TVenda.Destroy;
begin
  inherited;
end;

procedure TVenda.Clear;
begin
  FId := 0;
  FCliente := 0;
  FCarro := 0;
  FDataVenda := 0;
  FValor := 0;
end;

end.
