unit uCliente;

interface

type
  TCliente = class
  private
    FId: Integer;
    FNome: string;
    FCpf: string;

  public
    constructor Create;
    destructor Destroy; override;

    procedure Clear;
    property Id: Integer read FId write FId;
    property Nome: string read FNome write FNome;
    property CPF: string read FCpf write FCpf;

  end;
  implementation

{ TCliente }

constructor TCliente.Create;
begin
  inherited Create;
  Clear;
end;

destructor TCliente.Destroy;
begin
  inherited;
end;

procedure TCliente.Clear;
begin
  FId   := 0;
  FNome := '';
  FCpf  := '';
end;

end.
