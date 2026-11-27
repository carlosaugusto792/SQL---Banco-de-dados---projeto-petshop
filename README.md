# Pet Shop "Amigo de Patas" – Banco de Dados Relacional

Projeto acadêmico da disciplina **Banco de Dados I** (Ciência de Dados – Faculdade SENAI-FIEMG).
Modelagem e implementação em **MySQL** de um banco de dados para um pet shop: clientes, pets, funcionários, serviços e atendimentos.

## Problema

O pet shop registrava os atendimentos em agenda de papel, o que dificultava consultar o histórico de cada animal e saber quanto cada tipo de serviço faturava. O banco centraliza esses dados e permite gerar relatórios com SQL.

## Regras de negócio

- Cada pet pertence a um único cliente; um cliente pode ter vários pets.
- Não pode haver dois clientes com o mesmo CPF.
- Cada atendimento é de um pet e é feito por um funcionário.
- Um atendimento pode ter vários serviços, e um serviço pode aparecer em vários atendimentos (N:M).
- O valor cobrado fica registrado no atendimento, pois pode ser diferente do preço de tabela (descontos, retorno gratuito).
- Status do atendimento: Agendado, Concluido ou Cancelado.

## Modelo conceitual (DER)

![DER conceitual](diagramas/der_conceitual.png)

## Modelo lógico

![Modelo lógico](diagramas/modelo_logico.png)

| Tabela | PK | FK |
|---|---|---|
| cliente | id_cliente | – |
| pet | id_pet | id_cliente → cliente |
| funcionario | id_funcionario | – |
| servico | id_servico | – |
| atendimento | id_atendimento | id_pet → pet; id_funcionario → funcionario |
| atendimento_servico | id_atendimento + id_servico | id_atendimento → atendimento; id_servico → servico |

## Conteúdo do script

O arquivo [`sql/petshop.sql`](sql/petshop.sql) contém:

- `CREATE DATABASE` e `CREATE TABLE` das 6 tabelas, com chaves primárias, estrangeiras e restrições;
- 51 registros de exemplo;
- 5 consultas:

| # | Recurso | O que mostra |
|---|---|---|
| 1 | `SELECT` + `WHERE` | Cachorros com mais de 10 kg |
| 2 | `INNER JOIN` | Atendimentos com o nome do pet e do funcionário |
| 3 | `LEFT JOIN` | Todos os pets e seus atendimentos, incluindo os nunca atendidos |
| 4 | `GROUP BY` + `COUNT`, `SUM`, `AVG` | Faturamento por categoria de serviço |
| 5 | `GROUP BY` + `COUNT`, `MIN`, `MAX` | Quantidade de pets e peso por espécie |

## Como executar

1. Tenha o MySQL 8.0 instalado.
2. Abra o MySQL Command Line Client (ou o MySQL Workbench).
3. Execute o script:

```sql
source caminho/para/sql/petshop.sql
```

O script cria o banco `petshop`, insere os dados e roda as 5 consultas.

## Tecnologias

- MySQL 8.0
- SQL (DDL, DML e consultas)

## Autor

Carlos Augusto Martins Chaves Alves
