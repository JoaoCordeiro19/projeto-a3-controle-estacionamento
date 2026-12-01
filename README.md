# Projeto A3 – Banco de Dados para Controle de Estacionamento

Projeto acadêmico da UC Modelagem de Software – 2026/2. O banco controla clientes, veículos, estadias, mensalistas, tarifas, pagamentos, lojas conveniadas e ocorrências de um estacionamento.

## Integrantes

- João Vitor Cordeiro da Silva RA: 8261103091
- Michael dos Santos Silva RA: 824118724
- João Pedro Silva de Oliveira RA: 821225047

## Tecnologias e ferramentas

- SQLite
- DB Browser for SQLite
- brModelo (modelos conceitual e lógico)
- Git e GitHub

## Estrutura

```text
README.md
docs/
  01-conceitual/       # inserir aqui imagem e arquivo do modelo conceitual
  02-logico/           # inserir aqui imagem e arquivo do modelo lógico
  03-fisico/descricao.md
  decisoes.md
sql/
  00-base-fornecida.sql
  01-schema.sql
  02-dados.sql
  03-consultas.sql
```

## Como reproduzir no DB Browser for SQLite

1. Abra o DB Browser for SQLite e crie um banco novo, por exemplo `estacionamento.db`.
2. Abra a aba **Executar SQL**.
3. Execute integralmente `sql/00-base-fornecida.sql`.
4. Execute integralmente `sql/01-schema.sql`.
5. Execute integralmente `sql/02-dados.sql`.
6. Execute as consultas de `sql/03-consultas.sql`, individualmente ou em conjunto.
7. Salve o banco de dados.

A ordem dos scripts é obrigatória. A primeira etapa cria as tabelas fornecidas `marca` e `modelo`, que não devem ser alteradas. Os demais scripts criam e populam as tabelas do grupo.

## Consultas obrigatórias

O arquivo `sql/03-consultas.sql` contém as 17 consultas numeradas, com o enunciado de cada pergunta em comentário.

## Decisões e limitações

As decisões tomadas para completar regras omissas e adaptar os relacionamentos estão em `docs/decisoes.md`. A implementação preserva os nomes e entidades do modelo enviado, com a adaptação de `placa` em `contrato` necessária para representar o veículo contratado e executar as consultas exigidas.

## Dados

Os dados de teste são fictícios. A base de marcas e modelos é a disponibilizada pelo professor.

## Licença

Código e dados fictícios disponibilizados para fins acadêmicos. Sugestão: MIT para o código, mantendo a atribuição da base fornecida pelo professor.

Os resultados das 17 consultas com os dados de teste estão registrados em `docs/resultados-consultas.md`.
