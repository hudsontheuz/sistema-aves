unit uIMortalidadeRepository;

interface

uses
  System.Generics.Collections,
  uMortalidadeEntity;

type
  IMortalidadeRepository = interface
    ['{740B9F6D-FA57-49C0-B729-5A1A9EC5F5B5}']
    function Registrar(const AMortalidade: TMortalidade): Double;
    function ListByLote(ALoteId: Integer): TObjectList<TMortalidade>;
    function ObterTotalMortalidade(ALoteId: Integer): Integer;
  end;

implementation

end.
