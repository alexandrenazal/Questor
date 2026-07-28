unit uClienteDAO;

interface

uses
  System.SysUtils,
  System.Generics.Collections,
  FireDAC.Comp.Client,
  uDAOBase,
  uCliente;

type

  TClienteDAO = class(TDAOBase)

  public

    procedure Inserir(ACliente: TCliente);

    procedure Alterar(ACliente: TCliente);

    procedure Excluir(AId: Integer);


  end;

implementation

{ TClienteDAO }

Procedure TClienteDAO.Inserir(ACliente: TCliente);
begin

  StartTransaction;

  try

    SetSQL('INSERT INTO CLIENTE ' + '(ID, NOME, CPF) ' + 'VALUES ' +
      '(:ID, :NOME, :CPF)');

    Param('ID', ACliente.Id);
    Param('NOME', ACliente.Nome);
    Param('CPF', ACliente.Cpf);

    ExecSQL;

    Commit;

  except

    Rollback;
    raise;

  end;

end;

procedure TClienteDAO.Alterar(ACliente: TCliente);
begin

  StartTransaction;

  try

    SetSQL('UPDATE CLIENTE SET ' + 'NOME = :NOME, ' + 'CPF = :CPF ' +
      'WHERE ID = :ID');

    Param('ID', ACliente.Id);
    Param('NOME', ACliente.Nome);
    Param('CPF', ACliente.Cpf);

    ExecSQL;

    Commit;

  except

    Rollback;
    raise;

  end;

end;

procedure TClienteDAO.Excluir(AId: Integer);
begin

  StartTransaction;

  try

    SetSQL('DELETE FROM CLIENTE ' + 'WHERE ID = :ID');

    Param('ID', AId);

    ExecSQL;

    Commit;

  except

    Rollback;
    raise;

  end;

end;


end.
