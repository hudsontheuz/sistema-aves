program SistemaAves;

uses
  Vcl.Forms,
  uDatabaseDM in 'src\shared\Infrastructure\Persistence\uDatabaseDM.pas' {dmDatabase: TDataModule},
  uFrmMain in 'src\shared\UI\Forms\uFrmMain.pas' {FrmMain},
  uFrmLote in 'src\lote\UI\Forms\uFrmLote.pas' {FrmLote},
  uFrmPesagem in 'src\pesagem\UI\Forms\uFrmPesagem.pas' {FrmPesagem},
  uFrmMortalidade in 'src\mortalidade\UI\Forms\uFrmMortalidade.pas' {FrmMortalidade},
  uFrmResumoLote in 'src\lote\UI\Forms\uFrmResumoLote.pas' {FrmResumoLote},
  uDbConfig in 'src\shared\Infrastructure\Persistence\uDbConfig.pas',
  uDatabaseMigrator in 'src\shared\Infrastructure\Persistence\uDatabaseMigrator.pas',
  uViewUtils in 'src\shared\UI\uViewUtils.pas',
  uLoteIndicadorSaude in 'src\lote\Domain\Types\uLoteIndicadorSaude.pas',
  uLoteDomainException in 'src\lote\Domain\Exceptions\uLoteDomainException.pas',
  uLoteEntity in 'src\lote\Domain\Entities\uLoteEntity.pas',
  uILoteRepository in 'src\lote\Domain\Repositories\uILoteRepository.pas',
  uCriarLoteDTO in 'src\lote\Application\DTO\uCriarLoteDTO.pas',
  uListarLotesDTO in 'src\lote\Application\DTO\uListarLotesDTO.pas',
  uResumoLoteDTO in 'src\lote\Application\DTO\uResumoLoteDTO.pas',
  uCriarLoteUseCase in 'src\lote\Application\UseCases\uCriarLoteUseCase.pas',
  uListarLotesUseCase in 'src\lote\Application\UseCases\uListarLotesUseCase.pas',
  uObterResumoLoteUseCase in 'src\lote\Application\UseCases\uObterResumoLoteUseCase.pas',
  uLoteRepositoryFB in 'src\lote\Infrastructure\Persistence\uLoteRepositoryFB.pas',
  uPesagemDomainException in 'src\pesagem\Domain\Exceptions\uPesagemDomainException.pas',
  uPesagemEntity in 'src\pesagem\Domain\Entities\uPesagemEntity.pas',
  uIPesagemRepository in 'src\pesagem\Domain\Repositories\uIPesagemRepository.pas',
  uRegistrarPesagemDTO in 'src\pesagem\Application\DTO\uRegistrarPesagemDTO.pas',
  uListarPesagensDTO in 'src\pesagem\Application\DTO\uListarPesagensDTO.pas',
  uRegistrarPesagemUseCase in 'src\pesagem\Application\UseCases\uRegistrarPesagemUseCase.pas',
  uListarPesagensUseCase in 'src\pesagem\Application\UseCases\uListarPesagensUseCase.pas',
  uPesagemRepositoryFB in 'src\pesagem\Infrastructure\Persistence\uPesagemRepositoryFB.pas',
  uMortalidadeDomainException in 'src\mortalidade\Domain\Exceptions\uMortalidadeDomainException.pas',
  uMortalidadeEntity in 'src\mortalidade\Domain\Entities\uMortalidadeEntity.pas',
  uIMortalidadeRepository in 'src\mortalidade\Domain\Repositories\uIMortalidadeRepository.pas',
  uRegistrarMortalidadeDTO in 'src\mortalidade\Application\DTO\uRegistrarMortalidadeDTO.pas',
  uListarMortalidadesDTO in 'src\mortalidade\Application\DTO\uListarMortalidadesDTO.pas',
  uRegistrarMortalidadeUseCase in 'src\mortalidade\Application\UseCases\uRegistrarMortalidadeUseCase.pas',
  uListarMortalidadesUseCase in 'src\mortalidade\Application\UseCases\uListarMortalidadesUseCase.pas',
  uMortalidadeRepositoryFB in 'src\mortalidade\Infrastructure\Persistence\uMortalidadeRepositoryFB.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TdmDatabase, dmDatabase);
  Application.CreateForm(TFrmMain, FrmMain);
  Application.Run;
end.
