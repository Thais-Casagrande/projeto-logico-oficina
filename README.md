# Projeto Lógico de Banco de Dados — Oficina Mecânica

Desafio de projeto do bootcamp **Database Experience** (DIO): construir o esquema lógico de banco de dados do zero, a partir do esquema conceitual criado no desafio do módulo de modelagem, para o contexto de uma oficina mecânica, com a criação do script SQL para o esquema do banco de dados, a persistência de dados para testes e a elaboração de consultas SQL.

## Contexto do projeto lógico

O projeto aplica o mapeamento do esquema conceitual (ER) para o modelo relacional, com atenção às definições de chave primária e chave estrangeira e às constraints do esquema. Os relacionamentos N:M do modelo conceitual foram mapeados para tabelas associativas.

## Esquema lógico (tabelas)

| Tabela | Atributos principais | Descrição |
| --- | --- | --- |
| cliente | idCliente (PK), nome, endereco, contato | Cliente que leva o veículo à oficina. |
| veiculo | idVeiculo (PK), idCliente (FK), placa (UK), marca, modelo, ano | Veículo a ser consertado ou revisado. |
| mecanico | idMecanico (PK), nome, endereco, especialidade | Mecânico da oficina. |
| equipe | idEquipe (PK), nome | Equipe de mecânicos designada para um veículo. |
| mecanico_equipe | idMecanico (FK), idEquipe (FK) | Mecânicos de cada equipe (associativa N:M). |
| os | numero (PK), idVeiculo (FK), idEquipe (FK), dataEmissao, dataConclusao, status, valor, autorizadoCliente | Ordem de serviço preenchida pela equipe. |
| servico | idServico (PK), idTabela (FK), descricao, valor | Serviço executado. |
| tabela_mao_de_obra | idTabela (PK), descricao, valorHora | Tabela de referência de mão-de-obra. |
| peca | idPeca (PK), descricao, valor | Peça utilizada em uma OS. |
| os_servico | numeroOS (FK), idServico (FK), valor | Serviços de uma OS (associativa N:M). |
| os_peca | numeroOS (FK), idPeca (FK), quantidade, valor | Peças de uma OS (associativa N:M). |

## Arquivos

- `oficina.sql` — Script SQL completo: criação do banco de dados e das tabelas (DDL com chaves primárias, estrangeiras e constraints), inserção de dados para testes (DML) e consultas SQL (DQL).

## Consultas SQL (perguntas respondidas)

As consultas do arquivo `oficina.sql` respondem às seguintes perguntas e cobrem os tópicos exigidos pelo desafio:

1. **Quantos veículos cada cliente possui?** — `SELECT` com `COUNT`, `GROUP BY` e `ORDER BY`.
2. **Quais ordens de serviço estão em execução?** — Recuperação simples com `SELECT` e filtro com `WHERE`.
3. **Qual o valor total de cada ordem de serviço?** — Atributos derivados (`quantidade * valor`) com `SUM`, `GROUP BY` e `ORDER BY`.
4. **Quais mecânicos fazem parte de cada equipe?** — `JOIN` entre equipe, mecânico e a tabela associativa.
5. **Quais equipes executaram mais de uma ordem de serviço?** — Condição de filtro aos grupos com `HAVING`.
6. **Qual a situação das ordens de serviço, com cliente, veículo e equipe?** — `JOIN` entre OS, veículo, cliente e equipe.
7. **Quais serviços foram executados em cada ordem de serviço?** — `JOIN` entre OS, serviço e tabela de referência de mão-de-obra.
8. **Quais peças foram utilizadas em cada ordem de serviço?** — `JOIN` entre OS e peça, com quantidade.

## Ferramentas

- MySQL (script compatível com MySQL 8).
- Modelo construído a partir das aulas do bootcamp (MySQL Workbench).
