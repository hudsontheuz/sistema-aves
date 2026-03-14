## Como executar

### Pré-requisitos
- Windows 64 bits
- Firebird 4.0 x64 instalado
- `fbclient.dll` disponível em `C:\Program Files\Firebird\Firebird_4_0\fbclient.dll`
- acesso ao banco em `C:\firebird\AVALIACAOAVIARIO.FDB`

### Execução pelo código-fonte
1. Abra o projeto no Delphi 12.
2. Selecione a plataforma **Win64**.
3. Limpe os arquivos compilados antigos, se necessário.
4. Compile e execute.

### Execução pela release zipada
Este repositório inclui uma **release zipada** para facilitar a validação do sistema.

Fluxo esperado:
1. Extrair o conteúdo do zip de release.
2. Garantir que o Firebird esteja ativo na máquina.
3. Garantir acesso ao banco em `C:\firebird\AVALIACAOAVIARIO.FDB`.
4. Executar `SistemaAves.exe`.

---

## Sobre a release incluída no repositório

Este repositório inclui também uma **release zipada** junto ao projeto para facilitar a execução pelo avaliador.

A intenção é permitir que o avaliador:
- visualize o código-fonte no GitHub;
- execute a aplicação com menos esforço;
- analise tanto a implementação quanto o resultado final.

Para um projeto de produção, o ideal seria separar melhor código-fonte, artefatos de build e pipeline de entrega.
Para esta avaliação, a inclusão do zip no repositório foi uma decisão intencional para simplificar a validação do sistema.

---

# SistemaAves — 

Projeto desenvolvido para a apredizagem prática de Delphi com foco no controle de **lotes de aves**, **pesagem** e **mortalidade**, utilizando **Delphi 12**, **VCL**, **Firebird 4.0** e **FireDAC**.

O sistema foi organizado para separar regras de negócio dos detalhes de implementação, mantendo a solução pequena o suficiente para a avaliação, mas com estrutura suficiente para facilitar leitura, manutenção e evolução.

---

## Objetivo do sistema

O sistema permite:

- cadastrar lotes de aves;
- visualizar os lotes cadastrados;
- registrar pesagens por lote;
- registrar mortalidades por lote;
- visualizar o resumo do lote;
- calcular o indicador de saúde com base na mortalidade acumulada.

---

## Regras de negócio implementadas

### Lote
- Um lote possui uma quantidade inicial.
- A quantidade inicial é a referência principal das validações do sistema.

### Pesagem
- Toda pesagem pertence a um lote.
- Uma pesagem registra data, peso médio e quantidade pesada.
- A quantidade pesada não pode ultrapassar a quantidade inicial do lote.
- Ao registrar pesagem, o sistema considera o total pesado e a atualização do peso médio geral do lote.

### Mortalidade
- Toda mortalidade pertence a um lote.
- Uma mortalidade registra data, quantidade morta e observação.
- A soma das mortalidades não pode ultrapassar a quantidade inicial do lote.
- Ao registrar mortalidade, o sistema recalcula a mortalidade acumulada.

### Indicador de saúde
O estado de saúde do lote é calculado com base no percentual de mortalidade acumulada:

- menor que 5%: **verde**
- de 5% a 10%: **amarelo**
- acima de 10%: **vermelho**

---

## Tecnologias utilizadas

- Delphi 12
- VCL
- Firebird 4.0
- FireDAC
- Stored Procedures
- DFM
- DBGrid

---

## Estrutura do projeto

O projeto foi organizado por contexto de negócio, com separação entre domínio, aplicação, infraestrutura e interface.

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

## Banco de dados

O projeto utiliza **Firebird 4.0**.

Nesta versão da avaliação, para facilitar a execução, as configurações do banco foram mantidas diretamente no código, principalmente em:

- `src/shared/Infrastructure/Persistence/uDbConfig.pas`
- `src/shared/Infrastructure/Persistence/uDatabaseDM.pas`

### Configuração atual
- Servidor: `localhost`
- Porta: `3050`
- Usuário: `SYSDBA`
- Senha: `1234`
- Banco: `C:\firebird\AVALIACAOAVIARIO.FDB`
- VendorLib Firebird: `C:\Program Files\Firebird\Firebird_4_0\fbclient.dll`

### Observação importante
Essa escolha foi feita apenas para simplificar a execução da avaliação.
Em um projeto real, o ideal seria externalizar essas configurações para variáveis de ambiente, arquivo `.ini` ou outro mecanismo de configuração.

---

## Migrations e scripts SQL

O projeto usa **FireDAC + TFDScript** para preparar o banco e aplicar scripts SQL da pasta `database`.

### Ordem atual dos scripts
1. `01_tables.sql`
2. `02_sequences.sql`
3. `03_exceptions.sql`
4. `04_procedure_pesagem.sql`
5. `05_procedure_mortalidade.sql`
6. `06_seed_exemplo.sql`

---

## Pontos de arquitetura

O projeto busca separar:

- **complexidade essencial**: regras de lote, pesagem, mortalidade e indicador de saúde;
- **complexidade acidental**: Delphi, Firebird, FireDAC, forms, DFM, queries, procedures e detalhes de interface.

A ideia central foi evitar espalhar regra de negócio em:
- eventos de botão;
- SQL na tela;
- forms com validações centrais;
- data modules com decisões de domínio.

---

## Funcionalidades principais

- Cadastro de lotes
- Lançamento de pesagem
- Lançamento de mortalidade
- Resumo do lote
- Indicador de saúde do lote

---

## Observação final

O objetivo deste projeto não foi “complicar” a solução, mas organizar melhor o código para que ele fique mais claro, mais manutenível e com responsabilidades mais bem definidas mesmo em um sistema pequeno.

Para o contexto da avaliação, a prioridade foi:
- atender ao enunciado;
- implementar corretamente as regras pedidas;
- demonstrar organização de código;
- entregar uma aplicação executável e fácil de validar.
