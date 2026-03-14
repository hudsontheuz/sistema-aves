unit uILoteRepository;

interface

uses
  System.Generics.Collections,
  uLoteEntity;

type
  ILoteRepository = interface
    ['{C7B35C8C-7905-4DA8-8C35-F3B9C0F951D4}']
    function ExistsById(AId: Integer): Boolean;
    function GetById(AId: Integer): TLote;
    function ListAll: TObjectList<TLote>;
    function Save(const ALote: TLote): Integer;
    function ObterTotalMortalidade(AIdLote: Integer): Integer;
    function ObterPesoMedioGeral(AIdLote: Integer): Double;
  end;

implementation

end.
