unit uVendaDAO;

interface

uses
  System.SysUtils,
  FireDAC.Comp.Client,
  uDAOBase,
  uVenda;

type
  TVendaDAO = class(TDAOBase)
  public
    procedure Inserir(AVenda: TVenda);
    procedure Alterar(AVenda: TVenda);
    procedure Excluir(AId: Integer);
    Procedure LimparVendas;
  end;

implementation

{ TVendaDAO }

procedure TVendaDAO.Inserir(AVenda: TVenda);
begin
  StartTransaction;

  try
    SetSQL('INSERT INTO VENDA ' + '(ID_VEN, ID_CLIENTE_VEN, ID_CARRO_VEN, DT_VENDA) ' +
      'VALUES ' + '(:ID_VEN, :ID_CLIENTE_VEN, :ID_CARRO_VEN, :DT_VENDA)');

    Param('ID_VEN', AVenda.Id);
    Param('ID_CLIENTE_VEN', AVenda.Cliente);
    Param('ID_CARRO_VEN', AVenda.Carro);
    Param('DT_VENDA', FormatDateTime('yyyy-mm-dd', AVenda.DataVenda));

    ExecSQL;

    Commit;
  except
    Rollback;
    raise;
  end;
end;

procedure TVendaDAO.LimparVendas;
begin
  StartTransaction;

  try
    SetSQL('DELETE FROM VENDA');

    ExecSQL;

    Commit;
  except
    Rollback;
    raise;
  end;

end;

procedure TVendaDAO.Alterar(AVenda: TVenda);
begin
  StartTransaction;

  try
    SetSQL('UPDATE VENDA SET ' + 'ID_CLIENTE = :ID_CLIENTE, ' +
      'ID_CARRO = :ID_CARRO, ' + 'DATA_VENDA = :DATA_VENDA ' +
      'WHERE ID = :ID');

    Param('ID', AVenda.Id);
    Param('ID_CLIENTE', AVenda.Cliente);
    Param('ID_CARRO', AVenda.Carro);
    Param('DATA_VENDA', AVenda.DataVenda);

    ExecSQL;

    Commit;
  except
    Rollback;
    raise;
  end;
end;

procedure TVendaDAO.Excluir(AId: Integer);
begin
  StartTransaction;

  try
    SetSQL('DELETE FROM VENDA WHERE ID = :ID');

    Param('ID', AId);

    ExecSQL;

    Commit;
  except
    Rollback;
    raise;
  end;
end;

end.
