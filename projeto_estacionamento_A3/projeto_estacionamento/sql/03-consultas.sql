-- 01. Quais veículos estão no estacionamento agora (entrada sem saída)?
SELECT v.placa, e.data_hora_entrada
FROM estadia e JOIN veiculo v ON v.placa=e.placa
WHERE e.data_hora_saida IS NULL
ORDER BY e.data_hora_entrada ASC;

-- 02. Quais veículos cadastrados não têm cliente associado?
SELECT placa, cor, ano FROM veiculo WHERE id_cliente IS NULL ORDER BY placa;

-- 03. Quais mensalidades ainda não foram pagas? Mostre contrato, competência e vencimento.
SELECT id_contrato, printf('%02d/%04d',mes_competencia,ano_competencia) AS competencia, data_vencimento
FROM mensalidade WHERE data_pagamento IS NULL ORDER BY ano_competencia,mes_competencia;

-- 04. Qual era a tarifa por hora vigente em 05/03/2024?
SELECT valor_por_hora FROM tarifa
WHERE date(inicio_vigencia) <= '2024-03-05'
  AND (fim_vigencia IS NULL OR date(fim_vigencia) >= '2024-03-05');

-- 05. Quantas estadias começaram em cada dia?
SELECT date(data_hora_entrada) AS dia, COUNT(*) AS quantidade
FROM estadia GROUP BY date(data_hora_entrada) ORDER BY dia;

-- 06. Quanto foi recebido em cada forma de pagamento?
SELECT forma_pagamento, ROUND(SUM(valor),2) AS total_recebido
FROM pagamento GROUP BY forma_pagamento ORDER BY forma_pagamento;

-- 07. Quantas ocorrências houve de cada tipo?
SELECT tipo, COUNT(*) AS quantidade FROM ocorrencia GROUP BY tipo ORDER BY tipo;

-- 08. Qual a permanência média, em minutos, das estadias encerradas?
SELECT ROUND(AVG((julianday(data_hora_saida)-julianday(data_hora_entrada))*1440),2) AS media_minutos
FROM estadia WHERE data_hora_saida IS NOT NULL;

-- 09. Para cada estadia, mostrar a placa, a marca e o modelo do veículo.
SELECT e.id_estadia, v.placa, ma.nome AS marca, mo.nome AS modelo
FROM estadia e JOIN veiculo v ON v.placa=e.placa
JOIN modelo mo ON mo.cod_modelo=v.cod_modelo
JOIN marca ma ON ma.cod_marca=mo.cod_marca
ORDER BY e.id_estadia;

-- 10. Listar os contratos com o nome do cliente, a placa e o modelo do veículo.
SELECT c.id_contrato, cl.nome AS cliente, v.placa, mo.nome AS modelo,
       c.data_inicio, c.data_fim, c.valor_mensal
FROM contrato c JOIN cliente cl ON cl.id_cliente=c.id_cliente
JOIN veiculo v ON v.placa=c.placa
JOIN modelo mo ON mo.cod_modelo=v.cod_modelo
ORDER BY c.id_contrato;

-- 11. Quantas estadias cada loja conveniada vinculou, incluindo as lojas sem nenhuma?
SELECT l.id_loja, l.nome, COUNT(e.id_estadia) AS quantidade_estadias
FROM loja_conveniada l LEFT JOIN estadia e ON e.id_loja=l.id_loja
GROUP BY l.id_loja,l.nome ORDER BY l.id_loja;

-- 12. Listar as ocorrências com data e hora, tipo, placa do veículo e nome do funcionário que registrou.
SELECT o.data_hora,o.tipo,e.placa,f.nome AS funcionario
FROM ocorrencia o JOIN estadia e ON e.id_estadia=o.id_estadia
JOIN funcionario f ON f.id_funcionario=o.id_funcionario
ORDER BY o.data_hora;

-- 13. Quantas vagas estão livres agora?
SELECT es.capacidade_maxima-COUNT(e.id_estadia) AS vagas_livres
FROM estacionamento es LEFT JOIN estadia e
  ON e.id_estacionamento=es.id_estacionamento AND e.data_hora_saida IS NULL
GROUP BY es.id_estacionamento,es.capacidade_maxima;

-- 14. Qual o valor devido em cada estadia rotativa encerrada, pela tarifa vigente na data da entrada,
-- com fração contando como hora cheia?
SELECT e.id_estadia,e.placa,e.data_hora_entrada,e.data_hora_saida,
       t.valor_por_hora,
       CAST((julianday(e.data_hora_saida)-julianday(e.data_hora_entrada))*24 + 0.999999 AS INTEGER) AS horas_cobradas,
       ROUND(t.valor_por_hora * CAST((julianday(e.data_hora_saida)-julianday(e.data_hora_entrada))*24 + 0.999999 AS INTEGER),2) AS valor_devido
FROM estadia e JOIN veiculo v ON v.placa=e.placa
JOIN estadia_tarifa et ON et.id_estadia=e.id_estadia
JOIN tarifa t ON t.id_tarifa=et.id_tarifa
WHERE e.data_hora_saida IS NOT NULL
  AND NOT EXISTS (
    SELECT 1 FROM contrato c WHERE c.placa=e.placa
      AND date(e.data_hora_entrada) BETWEEN date(c.data_inicio) AND date(COALESCE(c.data_fim,'9999-12-31'))
  )
ORDER BY e.id_estadia;

-- 15. Classificar cada estadia como rotativa ou de mensalista (contrato vigente na entrada).
SELECT e.id_estadia,e.placa,e.data_hora_entrada,
       CASE WHEN EXISTS (
         SELECT 1 FROM contrato c WHERE c.placa=e.placa
           AND date(e.data_hora_entrada) BETWEEN date(c.data_inicio) AND date(COALESCE(c.data_fim,'9999-12-31'))
       ) THEN 'Mensalista' ELSE 'Rotativa' END AS tipo_estadia
FROM estadia e ORDER BY e.id_estadia;

-- 16. Auditoria: quais placas têm mais de uma estadia em aberto? (deve retornar vazio)
SELECT placa,COUNT(*) AS estadias_abertas
FROM estadia WHERE data_hora_saida IS NULL
GROUP BY placa HAVING COUNT(*)>1;

-- 17. Auditoria: quais contratos do mesmo veículo têm períodos sobrepostos? (deve retornar vazio)
SELECT c1.placa,c1.id_contrato AS contrato_1,c2.id_contrato AS contrato_2
FROM contrato c1 JOIN contrato c2
  ON c1.placa=c2.placa AND c1.id_contrato<c2.id_contrato
WHERE date(c1.data_inicio)<=date(COALESCE(c2.data_fim,'9999-12-31'))
  AND date(c2.data_inicio)<=date(COALESCE(c1.data_fim,'9999-12-31'));
