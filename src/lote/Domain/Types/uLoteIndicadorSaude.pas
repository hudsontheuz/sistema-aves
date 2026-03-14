unit uLoteIndicadorSaude;

interface

type
  TIndicadorSaudeLote = (islVerde, islAmarelo, islVermelho);

function IndicadorSaudeToString(const AValue: TIndicadorSaudeLote): string;

implementation

function IndicadorSaudeToString(const AValue: TIndicadorSaudeLote): string;
begin
  case AValue of
    islVerde: Result := 'Verde';
    islAmarelo: Result := 'Amarelo';
    islVermelho: Result := 'Vermelho';
  else
    Result := 'Indefinido';
  end;
end;

end.
