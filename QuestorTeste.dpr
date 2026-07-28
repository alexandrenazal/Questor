program QuestorTeste;

uses
  Vcl.Forms,
  uCliente in 'Model\uCliente.pas',
  UCarro in 'Model\UCarro.pas',
  uvenda in 'Model\uvenda.pas',
  uConnection in 'Connection\uConnection.pas',
  uDAOBase in 'DAO\uDAOBase.pas',
  uClienteDAO in 'DAO\uClienteDAO.pas',
  uCarroDAO in 'DAO\uCarroDAO.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Run;
end.
