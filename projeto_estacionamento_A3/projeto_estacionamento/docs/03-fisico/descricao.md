# Modelo físico – SQLite

O banco é implementado com tabelas relacionais, chaves primárias e estrangeiras, restrições `NOT NULL`, `UNIQUE`, `CHECK`, índice parcial e gatilhos.

- `INTEGER`: identificadores e quantidades inteiras.
- `TEXT`: nomes, documentos, placas, telefones, datas e horários.
- `REAL`: valores monetários e tarifas.
- `FOREIGN KEY`: integridade entre entidades.
- `CHECK`: validação de domínios e valores positivos.
- `UNIQUE`: unicidade de CPF, competência de mensalidade, pagamento por estadia e tarifa por estadia.
- Índice parcial: impede duas estadias abertas da mesma placa (RN05).
- Gatilhos: impedem períodos contratuais sobrepostos para a mesma placa (RN14).

O SQLite precisa executar `PRAGMA foreign_keys = ON;` em cada conexão para ativar a verificação de chaves estrangeiras.
