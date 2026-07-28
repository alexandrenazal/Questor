unit uClienteController;

interface

uses
  System.SysUtils,
  uCliente,
  uClienteDAO;

type
  TClienteController = class
  private
    FClienteDAO: TClienteDAO;
  public
    constructor Create;
    destructor Destroy; override;

    procedure Inserir(ACliente: TCliente);
    procedure Alterar(ACliente: TCliente);
    procedure Excluir(AId: Integer);
    procedure LimparTabela;
    procedure InserirCincoClientes;
    function NovoCliente(AId: Integer; const ANome, ACpf: string): TCliente;
  end;

implementation

{ TClienteController }

constructor TClienteController.Create;
begin
  inherited Create;
  FClienteDAO := TClienteDAO.Create;
end;

destructor TClienteController.Destroy;
begin
  FClienteDAO.Free;
  inherited;
end;

function TClienteController.NovoCliente(AId: Integer; const ANome: string;
  const ACpf: string): TCliente;

begin
  Result := TCliente.Create;
  Result.Id := AId;
  Result.Nome := ANome;
  Result.CPF := ACpf;
end;

procedure TClienteController.Inserir(ACliente: TCliente);
begin
  FClienteDAO.Inserir(ACliente);
end;

procedure TClienteController.Alterar(ACliente: TCliente);
begin
  FClienteDAO.Alterar(ACliente);
end;

procedure TClienteController.Excluir(AId: Integer);
begin
  FClienteDAO.Excluir(AId);
end;

procedure TClienteController.InserirCincoClientes;
var
  Clientes: TArray<TCliente>;
  I: Integer;
begin
  SetLength(Clientes, 5);

  for I := 0 to High(Clientes) do
    Clientes[I] := TCliente.Create;

  Clientes[0] := NovoCliente(1, 'Alexandre fonseca', '01234567890');
  Clientes[1] := NovoCliente(2, 'Daniele Nogueira', '02345678901');
  Clientes[2] := NovoCliente(3, 'Antonio Carlos', '03456789012');
  Clientes[3] := NovoCliente(4, 'Thiago Fonseca', '04567890123');
  Clientes[4] := NovoCliente(5, 'Antonella Nogueira', '05678901234');

  for I := 0 to High(Clientes) do
    FClienteDAO.Inserir(Clientes[I]);
end;

procedure TClienteController.LimparTabela;
begin
  FClienteDAO.LimparTabela;
end;

end.
