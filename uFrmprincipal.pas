unit uFrmprincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls;

type
  TFrmPrincipal = class(TForm)
    btnInserirClientes: TButton;
    BtnInserirCarros: TButton;
    BtnInserirVandas: TButton;
    procedure btnInserirClientesClick(Sender: TObject);
    procedure BtnInserirCarrosClick(Sender: TObject);
    procedure BtnInserirVandasClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmPrincipal: TFrmPrincipal;

implementation

{$R *.dfm}

uses uCarroController, uClienteController, uVendaController;

procedure TFrmPrincipal.BtnInserirCarrosClick(Sender: TObject);
var
  CarroController: TCarroController;
begin

  try

    CarroController := TCarroController.Create;

    CarroController.LimparCarros;

    CarroController.InserirCincoCarros;
    ShowMessage('Dados Inseridos com Sucesso!');
  Except
    ShowMessage('Erro na inserção de dados!');
  end;

end;

procedure TFrmPrincipal.btnInserirClientesClick(Sender: TObject);
var
  ClientesController: TClienteController;
begin

  try

    ClientesController := ClientesController.Create;

    ClientesController.LimparTabela;

    ClientesController.InserirCincoClientes;
    ShowMessage('Dados Inseridos com Sucesso!');
  Except
    ShowMessage('Erro na inserção de dados!');
  end;

end;

procedure TFrmPrincipal.BtnInserirVandasClick(Sender: TObject);
var
  VendasController: TVendaController;
begin

  try

    VendasController := VendasController.Create;

    VendasController.LimparTabela;

    VendasController.InserirCincoVendas;
    ShowMessage('Dados Inseridos com Sucesso!');
  Except
    ShowMessage('Erro na inserção de dados!');
  end;

end;

end.
