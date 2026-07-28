unit uCarroController;

interface

uses
  System.SysUtils,
  uCarro,
  uCarroDAO;

type
  TCarroController = class
  private
    FCarroDAO: TCarroDAO;
  public
    constructor Create;
    destructor Destroy; override;

    procedure Inserir(ACarro: TCarro);
    procedure Alterar(ACarro: TCarro);
    procedure Excluir(AId: Integer);
    procedure InserirCincoCarros;
    procedure LimparCarros;
    function NovoCarro(AId: Integer; AModelo: string;
      ADataLancamento: TDate): TCarro;
  end;

implementation

{ TCarroController }

constructor TCarroController.Create;
begin
  inherited Create;
  FCarroDAO := TCarroDAO.Create;
end;

destructor TCarroController.Destroy;
begin
  FCarroDAO.Free;
  inherited;
end;

procedure TCarroController.Inserir(ACarro: TCarro);
begin
  FCarroDAO.Inserir(ACarro);
end;

procedure TCarroController.Alterar(ACarro: TCarro);
begin
  FCarroDAO.Alterar(ACarro);
end;

procedure TCarroController.Excluir(AId: Integer);
begin
  FCarroDAO.Excluir(AId);
end;

procedure TCarroController.InserirCincoCarros;
var
  Carros: TArray<TCarro>;
  I: Integer;
begin
  SetLength(Carros, 5);

  for I := 0 to High(Carros) do
    Carros[I] := TCarro.Create;

  Carros[0] := NovoCarro(1, 'Palio', EncodeDate(2023, 8, 30));
  Carros[1] := NovoCarro(2, 'Honda HRV', EncodeDate(2023, 8, 30));
  Carros[2] := NovoCarro(3, 'Honda CITY', EncodeDate(2023, 8, 30));
  Carros[3] := NovoCarro(4, 'Honda Civic', EncodeDate(2023, 8, 30));
  Carros[4] := NovoCarro(5, 'Gol', EncodeDate(2023, 8, 30));

  try
    for I := 0 to High(Carros) do
      FCarroDAO.Inserir(Carros[I]);
  finally
    for I := 0 to High(Carros) do
      Carros[I].Free;
  end;
end;

procedure TCarroController.LimparCarros;
begin
  FCarroDAO.LimparCarros;
end;

function TCarroController.NovoCarro(AId: Integer; AModelo: string;
  ADataLancamento: TDate): TCarro;
begin
  Result := TCarro.Create;
  Result.Id := AId;
  Result.Modelo := AModelo;
  Result.DataLancamento := ADataLancamento;
end;

end.
