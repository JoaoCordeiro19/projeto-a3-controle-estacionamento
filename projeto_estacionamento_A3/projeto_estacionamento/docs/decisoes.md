# Decisões de modelagem

1. **Contrato e veículo:** o diagrama lógico recebido apresenta `id_estadia` em `Contrato`, mas a RN12 define que o contrato pertence a um único veículo e a consulta 10 precisa recuperar a placa/modelo diretamente. Por isso, a implementação acrescenta `placa` como FK obrigatória em `contrato`. O campo `id_estadia` do diagrama foi mantido como FK opcional para preservar o atributo desenhado, embora não seja necessário para identificar o veículo contratado.

2. **Estadia_Tarifa:** a tabela associativa do modelo lógico foi mantida. Foi acrescentado `UNIQUE(id_estadia)` para assegurar que cada estadia tenha no máximo uma tarifa, conforme a RN08/RN09.

3. **Datas e horários:** datas e horários são armazenados como `TEXT` no padrão ISO `AAAA-MM-DD` e `AAAA-MM-DD HH:MM:SS`, permitindo comparação e uso das funções de data do SQLite.

4. **Valores monetários:** tarifas, mensalidades e pagamentos usam `REAL`, com validação de valores positivos. Em sistemas financeiros de produção, centavos inteiros (`INTEGER`) também seriam uma alternativa adequada.

5. **Identificadores textuais:** CPF, telefone e placa usam `TEXT`, pois podem conter zeros à esquerda, letras ou símbolos e não são usados em cálculos.
6. **Estadia mensalista:** a classificação é calculada pela existência de contrato cujo período inclui a data/hora de entrada. Estadia mensalista não recebe tarifa associada nem pagamento.

7. **Tarifa histórica:** a tarifa aplicável é registrada na associação `estadia_tarifa` no momento do cadastro da estadia, preservando o valor histórico mesmo que novas tarifas sejam cadastradas depois.

8. **RN05:** um índice único parcial impede duas estadias abertas para a mesma placa.

9. **RN14:** gatilhos (`TRIGGER`) impedem inserir ou atualizar contratos com períodos sobrepostos para a mesma placa. A consulta 17 também audita essa condição.

10. **Loja conveniada:** a FK `id_loja` em `estadia` é opcional, pois uma estadia pode não estar vinculada a loja.

11. **Pagamento:** `id_estadia` é único em `pagamento`, garantindo no máximo um pagamento por estadia; a regra de negócio e os dados de teste garantem pagamento apenas para estadias rotativas encerradas.

12. **Dados de teste:** todos os nomes, CPFs, telefones, e-mails e placas são fictícios. A base `marca`/`modelo` é a fornecida pelo professor e não deve ser modificada.
