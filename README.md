# Celestial Bodies Database

Banco de dados relacional em **PostgreSQL** desenvolvido como projeto de certificação do curso **Relational Databases** do freeCodeCamp.

## Estrutura

O arquivo `universe.sql` cria o banco de dados `universe` com cinco tabelas relacionadas:

- `galaxy` — galáxias
- `star` — estrelas (chave estrangeira para `galaxy`)
- `planet` — planetas
- `moon` — luas
- `asteroid` — asteroides

As tabelas usam chaves primárias `SERIAL`, restrições `UNIQUE` e `NOT NULL` e chaves estrangeiras ligando os corpos celestes.

## Como usar

Com o PostgreSQL instalado, basta executar o script:

```bash
psql -U postgres -f universe.sql
```

Isso cria o banco de dados e popula as tabelas.

## Tecnologias

- PostgreSQL
- SQL
