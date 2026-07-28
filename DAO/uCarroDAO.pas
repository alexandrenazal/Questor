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

    Procedure limparCarros;

  end;

implementation

{ TCarroDAO }

procedure TCarroDAO.Inserir(ACarro: TCarro);
begin

  StartTransaction;

  try

    SetSQL('INSERT INTO CARRO ' + '(ID_CAR, MODELO_CAR, DT_LANCAMENTO_CAR) ' +
      'VALUES ' + '(:ID_CAR, :MODELO_CAR, :DT_LANCAMENTO_CAR)');

    Param('ID_CAR', ACarro.Id);
    Param('MODELO_CAR', ACarro.Modelo);
    Param('DT_LANCAMENTO_CAR', FormatDateTime('yyyy-mm-dd', ACarro.DataLancamento));

    ExecSQL;

    Commit;

  except

    Rollback;
    raise;

  end;

end;

procedure TCarroDAO.limparCarros;
begin
   StartTransaction;

  try

    SetSQL('DELETE FROM CARRO' );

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

    SetSQL('UPDATE CARRO SET ' + 'MODELO_CAR=:MODELO, ' +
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
