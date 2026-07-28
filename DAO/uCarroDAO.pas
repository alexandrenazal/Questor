unit uCarroDAO;

interface

uses
  System.SysUtils,
  System.Generics.Collections,
  uDAOBase,
  uCarro;

type

  TCarroDAO = class(TDAOBase)

  public

    procedure Inserir(ACarro: TCarro);

    procedure Alterar(ACarro: TCarro);

    procedure Excluir(AId: Integer);

  end;

implementation

{ TCarroDAO }

procedure TCarroDAO.Inserir(ACarro: TCarro);
begin

  StartTransaction;

  try

    SetSQL('INSERT INTO CARRO ' + '(IDCAR, MODELO, DT_LANCAMENTO_CAR) ' +
      'VALUES ' + '(:IDCAR, :MODELO, :DT_LANCAMENTO_CAR)');

    Param('IDCAR', ACarro.Id);
    Param('MODELO', ACarro.Modelo);
    Param('DT_LANCAMENTO_CAR', ACarro.DataLancamento);

    ExecSQL;

    Commit;

  except

    Rollback;
    raise;

  end;

end;

procedure TCarroDAO.Alterar(ACarro: TCarro);
begin

  StartTransaction;

  try

    SetSQL('UPDATE CARRO SET ' + 'MODELO=:MODELO, ' +
      'DT_LANCAMENTO_CAR=:DT_LANCAMENTO_CAR, ' + 'WHERE IDCAR=:IDCAR');

    Param('IDCAR', ACarro.Id);
    Param('MODELO', ACarro.Modelo);
    Param('DT_LANCAMENTO_CAR', ACarro.DataLancamento);

    ExecSQL;

    Commit;

  except

    Rollback;
    raise;

  end;

end;

procedure TCarroDAO.Excluir(AId: Integer);
begin

  StartTransaction;

  try

    SetSQL('DELETE FROM CARRO ' + 'WHERE IDCAR=:IDCAR');

    Param('IDCAR', AId);

    ExecSQL;

    Commit;

  except

    Rollback;
    raise;

  end;

end;

end.
