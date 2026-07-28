unit uVendaController;

interface

uses
  System.SysUtils,
  uVenda,
  uVendaDAO;

type
  TVendaController = class
  private
    FVendaDAO: TVendaDAO;
  public
    constructor Create;
    destructor Destroy; override;

    procedure Inserir(AVenda: TVenda);
    procedure Alterar(AVenda: TVenda);
    procedure Excluir(AId: Integer);
    procedure InserirCincoVendas;
    procedure LimparVendas;
  end;

implementation

{ TVendaController }

constructor TVendaController.Create;
begin
  inherited;
  FVendaDAO := TVendaDAO.Create;
end;

destructor TVendaController.Destroy;
begin
  FVendaDAO.Free;
  inherited;
end;

procedure TVendaController.Inserir(AVenda: TVenda);
begin
  FVendaDAO.Inserir(AVenda);
end;

procedure TVendaController.Alterar(AVenda: TVenda);
begin
  FVendaDAO.Alterar(AVenda);
end;

procedure TVendaController.Excluir(AId: Integer);
begin
  FVendaDAO.Excluir(AId);
end;

procedure TVendaController.InserirCincoVendas;
var
  Vendas: TArray<TVenda>;
  I: Integer;
begin
  SetLength(Vendas, 5);

  Vendas[0] := TVenda.Create;
  Vendas[0].Id := 1;
  Vendas[0].Cliente := 1;
  Vendas[0].Carro := 1;
  Vendas[0].DataVenda := EncodeDate(2026, 1, 10);

  Vendas[1] := TVenda.Create;
  Vendas[1].Id := 2;
  Vendas[1].Cliente := 2;
  Vendas[1].Carro := 2;
  Vendas[1].DataVenda := EncodeDate(2026, 1, 11);

  Vendas[2] := TVenda.Create;
  Vendas[2].Id := 3;
  Vendas[2].Cliente := 3;
  Vendas[2].Carro := 3;
  Vendas[2].DataVenda := EncodeDate(2026, 1, 12);

  Vendas[3] := TVenda.Create;
  Vendas[3].Id := 4;
  Vendas[3].Cliente := 4;
  Vendas[3].Carro := 4;
  Vendas[3].DataVenda := EncodeDate(2026, 1, 13);

  Vendas[4] := TVenda.Create;
  Vendas[4].Id := 5;
  Vendas[4].Cliente := 5;
  Vendas[4].Carro := 5;
  Vendas[4].DataVenda := EncodeDate(2026, 1, 14);

  try
    for I := 0 to High(Vendas) do
      FVendaDAO.Inserir(Vendas[I]);
  finally
    for I := 0 to High(Vendas) do
      Vendas[I].Free;
  end;
end;

procedure TVendaController.LimparVendas;
begin
FVendaDAO.LimparVendas;
end;

end.
