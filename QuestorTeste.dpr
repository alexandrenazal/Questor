program QuestorTeste;

uses
  Vcl.Forms,
  uCliente in 'Model\uCliente.pas',
  UCarro in 'Model\UCarro.pas',
  uvenda in 'Model\uvenda.pas',
  uConnection in 'Connection\uConnection.pas',
  uDAOBase in 'DAO\uDAOBase.pas',
  uClienteDAO in 'DAO\uClienteDAO.pas',
  uCarroDAO in 'DAO\uCarroDAO.pas',
  uClienteController in 'Controller\uClienteController.pas',
  uCarroController in 'Controller\uCarroController.pas',
  uVendaController in 'Controller\uVendaController.pas',
  uVendaDAO in 'DAO\uVendaDAO.pas',
  uFrmprincipal in 'uFrmprincipal.pas' {FrmPrincipal};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFrmPrincipal, FrmPrincipal);
  Application.Run;
end.
