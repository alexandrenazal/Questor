unit UCarro;

interface

type
  TCarro = class
  private
    FId: Integer;
    FModelo: string;
    FDataLancamento: TDate;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Clear;

    property Id: Integer read FId write FId;
    property Modelo: string read FModelo write FModelo;
    property DataLancamento: TDate read FDataLancamento write FDataLancamento;
  end;

implementation

{ TCarro }

constructor TCarro.Create;
begin
  inherited Create;
  Clear;
end;

destructor TCarro.Destroy;
begin
  inherited;
end;

procedure TCarro.Clear;
begin
  FId := 0;
  FModelo := '';
  FDataLancamento := 0;
end;

end.
