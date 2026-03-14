# Architecture — SistemaAves

## Visão geral

O projeto foi estruturado com uma adaptação de **Clean Architecture** para o contexto de uma aplicação **Delphi VCL**, organizada por **contextos de negócio**.

Em vez de concentrar tudo em uma estrutura puramente técnica, a solução foi dividida por áreas do domínio:

- `lote`
- `pesagem`
- `mortalidade`
- `shared`

Dentro de cada contexto, a organização separa responsabilidades entre:

- **Domain**
- **Application**
- **Infrastructure**
- **UI**

Essa abordagem ajuda a manter as regras de negócio mais explícitas e reduz o acoplamento entre tela, banco e domínio.

---

## Motivação da arquitetura

Mesmo sendo um projeto pequeno, a escolha dessa arquitetura teve alguns objetivos claros:

- evitar regras de negócio espalhadas em forms e eventos;
- evitar SQL diretamente acoplado à tela;
- deixar o domínio mais legível;
- separar regras essenciais de detalhes técnicos;
- facilitar manutenção e evolução;
- demonstrar organização de código além de uma abordagem puramente procedural.

A intenção não foi exagerar na complexidade, mas aplicar uma estrutura coerente com o tamanho do projeto.

---

## Estrutura por contexto

```text
src/
  lote/
    Application/
    Domain/
    Infrastructure/
    UI/

  pesagem/
    Application/
    Domain/
    Infrastructure/
    UI/

  mortalidade/
    Application/
    Domain/
    Infrastructure/
    UI/

  shared/
    Infrastructure/
      Persistence/
    UI/
      Forms/
```

---

## Camadas utilizadas

## 1. Domain

A camada de domínio concentra a **complexidade essencial** do sistema.

Ela contém:
- entidades;
- exceções de domínio;
- tipos e regras centrais;
- contratos de repositório.

### Exemplos
- `uLoteEntity`
- `uPesagemEntity`
- `uMortalidadeEntity`
- `uLoteIndicadorSaude`
- `uILoteRepository`
- `uIPesagemRepository`
- `uIMortalidadeRepository`

### Responsabilidade
Responder perguntas como:
- o que é um lote?
- quais validações uma pesagem precisa respeitar?
- quando uma mortalidade é válida?
- como o indicador de saúde é definido?

Essa camada não deve depender de form, grid, botão ou SQL de interface.

---

## 2. Application

A camada de aplicação coordena os **casos de uso** do sistema.

Ela recebe dados de entrada, orquestra o fluxo e usa os contratos definidos pelo domínio.

### Exemplos
- `uCriarLoteUseCase`
- `uListarLotesUseCase`
- `uObterResumoLoteUseCase`
- `uRegistrarPesagemUseCase`
- `uListarPesagensUseCase`
- `uRegistrarMortalidadeUseCase`
- `uListarMortalidadesUseCase`

### Responsabilidade
Transformar intenções do sistema em fluxo executável, por exemplo:
- cadastrar lote;
- registrar pesagem;
- registrar mortalidade;
- consultar resumo do lote.

A camada de aplicação não deveria conhecer detalhes de tela ou detalhes físicos do banco, apenas contratos.

---

## 3. Infrastructure

A camada de infraestrutura implementa os detalhes técnicos necessários para o sistema funcionar.

Ela contém:
- conexão com Firebird;
- repositórios concretos;
- integração com FireDAC;
- execução de procedures;
- migração/preparação de banco;
- acesso físico aos dados.

### Exemplos
- `uDatabaseDM`
- `uDbConfig`
- `uDatabaseMigrator`
- `uLoteRepositoryFB`
- `uPesagemRepositoryFB`
- `uMortalidadeRepositoryFB`

### Responsabilidade
Responder a perguntas como:
- como conectar no banco?
- como consultar os dados?
- como persistir uma pesagem?
- como executar uma stored procedure?

Essa camada conhece Firebird e FireDAC, mas não deve decidir regra de negócio principal.

---

## 4. UI

A camada de interface contém os forms e a interação com o usuário.

### Exemplos
- `uFrmMain`
- `uFrmLote`
- `uFrmPesagem`
- `uFrmMortalidade`
- `uFrmResumoLote`

### Responsabilidade
- coletar dados digitados pelo usuário;
- acionar casos de uso;
- exibir mensagens;
- atualizar telas e grids;
- apresentar o resultado ao usuário.

A tela deve funcionar como ponto de entrada e saída, sem concentrar a regra central do sistema.

---

## Complexidade essencial vs complexidade acidental

Uma preocupação central do projeto foi separar:

### Complexidade essencial
Regras que fazem parte do problema de negócio:
- lote com quantidade inicial;
- pesagem vinculada a lote;
- mortalidade vinculada a lote;
- limite da quantidade pesada;
- limite da mortalidade acumulada;
- cálculo do indicador de saúde.

### Complexidade acidental
Detalhes de implementação:
- Delphi
- VCL
- Firebird
- FireDAC
- stored procedures
- DFM
- organização de units
- forms e grids

Essa distinção foi importante para evitar que decisões de tecnologia contaminassem o domínio.

---

## Organização por contexto em vez de organização puramente técnica

Em vez de uma árvore única como:

```text
Domain/
Application/
Infrastructure/
Presentation/
```

o projeto foi dividido por áreas de negócio e, dentro de cada área, separou as camadas.

Essa escolha aproxima o código dos casos reais do sistema e ajuda a manter cada contexto mais isolado.

### Exemplo
`lote` possui suas próprias entidades, DTOs, use cases, repositório e forms relacionados.
O mesmo vale para `pesagem` e `mortalidade`.

Essa organização favorece:
- localização mais rápida do código;
- menor acoplamento entre módulos;
- leitura mais orientada ao domínio.

---

## Dependências esperadas

A direção desejada de dependência é:

- `UI` depende de `Application`
- `Application` depende de `Domain`
- `Infrastructure` implementa contratos definidos por `Domain/Application`
- `Domain` não depende de `UI`
- `Domain` não depende de FireDAC
- `Domain` não depende de Firebird

Em resumo:
- o centro da regra deve estar no domínio;
- as tecnologias devem ficar mais para fora.

---

## Papel do DataModule

O `uDatabaseDM` foi mantido como ponto central da conexão com o banco.

Ele existe para resolver uma necessidade técnica do Delphi/FireDAC, mas a intenção da arquitetura é impedir que ele vire um local de regra de negócio.

Ou seja:
- conexão, configuração e acesso técnico: sim;
- decisão de regra do sistema: não.

---

## Stored Procedures

O projeto utiliza stored procedures em integração com o Firebird conforme o contexto da avaliação.

Esse uso foi tratado como detalhe de infraestrutura e persistência, não como núcleo da modelagem de domínio.

A regra do sistema continua sendo pensada primeiro no domínio e na aplicação, enquanto a procedure cumpre o papel de mecanismo técnico de persistência.

---

## Decisões pragmáticas para a avaliação

Como o projeto foi feito para avaliação, algumas decisões foram pragmáticas:

- credenciais do banco ficaram no código;
- configuração do banco foi simplificada para facilitar execução;
- uma release zipada acompanha o projeto;
- o foco principal foi demonstrar domínio do problema e organização da solução.

Essas decisões não representam necessariamente o desenho ideal para produção, mas foram adequadas para o objetivo da entrega.

---

## Benefícios da abordagem adotada

- melhor separação de responsabilidades;
- maior clareza entre regra de negócio e detalhe técnico;
- menor acoplamento entre tela e persistência;
- casos de uso mais explícitos;
- código mais organizado para leitura e manutenção;
- arquitetura compatível com a escala do projeto.

---

## Resumo final

A arquitetura utilizada no projeto pode ser resumida assim:

- organização por contexto de negócio;
- separação entre domínio, aplicação, infraestrutura e interface;
- regras centrais fora da tela;
- infraestrutura isolando Firebird e FireDAC;
- interface focada em entrada e saída de dados.

O objetivo foi construir uma solução pequena, mas com uma base mais limpa, explícita e sustentável do que uma implementação totalmente concentrada em form, eventos e SQL direto na interface.
