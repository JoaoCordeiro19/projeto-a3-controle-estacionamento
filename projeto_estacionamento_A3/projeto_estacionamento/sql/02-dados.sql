PRAGMA foreign_keys = ON;

INSERT INTO estacionamento VALUES (1, 'Estacionamento Central', 'Rua das Flores, 120 - São Paulo/SP', 80);
INSERT INTO funcionario VALUES
(1,'Ana Souza','Atendente','11990000001','ana@exemplo.com'),
(2,'Bruno Lima','Operador','11990000002','bruno@exemplo.com'),
(3,'Carla Mendes','Supervisora','11990000003','carla@exemplo.com');
INSERT INTO cliente VALUES
(1,'Cliente Fictício 01','12345678901','11981110001','cliente01@exemplo.com'),
(2,'Cliente Fictício 02','12345678902','11981110002','cliente02@exemplo.com'),
(3,'Cliente Fictício 03','12345678903','11981110003','cliente03@exemplo.com'),
(4,'Cliente Fictício 04','12345678904','11981110004','cliente04@exemplo.com'),
(5,'Cliente Fictício 05','12345678905','11981110005','cliente05@exemplo.com');
INSERT INTO loja_conveniada VALUES
(1,'Mercado Exemplo'),(2,'Farmácia Exemplo'),(3,'Cafeteria Exemplo');

-- 15 veículos, 5 modelos e 3 marcas; 3 sem cliente associado.
INSERT INTO veiculo VALUES
('ABC1D23','Prata',2020,1,1),('DEF2G34','Preto',2021,2,15),('GHI3J45','Branco',2019,3,23),
('JKL4M56','Azul',2022,4,39),('MNO5P67','Vermelho',2018,5,41),('PQR6S78','Cinza',2023,NULL,7),
('STU7V89','Branco',2017,NULL,22),('VWX8Y90','Preto',2020,NULL,28),('YZA9B01','Prata',2021,1,2),
('BCD0E12','Azul',2019,2,16),('EFG1H23','Verde',2022,3,24),('HIJ2K34','Cinza',2016,4,40),
('KLM3N45','Branco',2020,5,8),('NOP4Q56','Preto',2024,1,9),('RST5U67','Prata',2015,2,17);

INSERT INTO tarifa VALUES
(1,10.00,'2024-01-01','2026-10-31'),
(2,12.00,'2026-11-01',NULL);

-- Contratos associados ao cliente titular e a um único veículo.
-- id_estadia permanece como campo opcional existente no modelo lógico recebido.
INSERT INTO contrato (id_contrato,data_inicio,data_fim,valor_mensal,id_cliente,placa,id_estadia) VALUES
(1,'2026-01-01',NULL,250.00,1,'ABC1D23',NULL),
(2,'2026-02-01','2026-12-31',230.00,2,'DEF2G34',NULL),
(3,'2025-01-01','2025-12-31',220.00,3,'GHI3J45',NULL);

INSERT INTO mensalidade VALUES
(1,10,2026,'2026-10-10','2026-10-09',1),
(2,11,2026,'2026-11-10','2026-11-08',1),
(3,12,2026,'2026-12-10',NULL,1),
(4,10,2026,'2026-10-10',NULL,2),
(5,11,2026,'2026-11-10','2026-11-09',2),
(6,12,2026,'2026-12-10',NULL,2);

-- 30 estadias em três datas; 5 de mensalistas; 3 abertas; permanências fracionadas.
INSERT INTO estadia VALUES
(1,'2026-11-20 08:00:00','2026-11-20 10:30:00','ABC1D23',1,1,1),
(2,'2026-11-20 08:15:00','2026-11-20 11:00:00','DEF2G34',1,2,2),
(3,'2026-11-20 08:30:00','2026-11-20 09:10:00','PQR6S78',1,1,NULL),
(4,'2026-11-20 09:00:00','2026-11-20 12:20:00','GHI3J45',1,3,1),
(5,'2026-11-20 09:15:00','2026-11-20 10:00:00','JKL4M56',1,2,NULL),
(6,'2026-11-20 09:30:00','2026-11-20 13:00:00','MNO5P67',1,1,2),
(7,'2026-11-20 10:00:00','2026-11-20 12:00:00','STU7V89',1,2,NULL),
(8,'2026-11-20 10:15:00','2026-11-20 11:45:00','VWX8Y90',1,3,NULL),
(9,'2026-11-20 10:30:00','2026-11-20 14:00:00','YZA9B01',1,1,NULL),
(10,'2026-11-20 11:00:00','2026-11-20 13:00:00','BCD0E12',1,2,NULL),
(11,'2026-11-21 08:00:00','2026-11-21 10:00:00','ABC1D23',1,1,NULL),
(12,'2026-11-21 08:10:00','2026-11-21 09:20:00','DEF2G34',1,2,NULL),
(13,'2026-11-21 08:20:00','2026-11-21 11:50:00','EFG1H23',1,3,1),
(14,'2026-11-21 08:30:00','2026-11-21 10:00:00','HIJ2K34',1,1,NULL),
(15,'2026-11-21 09:00:00','2026-11-21 12:00:00','KLM3N45',1,2,2),
(16,'2026-11-21 09:15:00','2026-11-21 11:00:00','NOP4Q56',1,3,NULL),
(17,'2026-11-21 09:30:00','2026-11-21 12:30:00','RST5U67',1,1,NULL),
(18,'2026-11-21 10:00:00','2026-11-21 12:30:00','PQR6S78',1,2,NULL),
(19,'2026-11-21 10:30:00','2026-11-21 11:30:00','STU7V89',1,3,NULL),
(20,'2026-11-21 11:00:00','2026-11-21 14:30:00','VWX8Y90',1,1,NULL),
(21,'2026-11-22 08:00:00','2026-11-22 10:00:00','ABC1D23',1,1,NULL),
(22,'2026-11-22 08:15:00','2026-11-22 10:45:00','DEF2G34',1,2,NULL),
(23,'2026-11-22 08:30:00','2026-11-22 09:30:00','YZA9B01',1,3,NULL),
(24,'2026-11-22 09:00:00','2026-11-22 11:30:00','BCD0E12',1,1,NULL),
(25,'2026-11-22 09:15:00','2026-11-22 12:45:00','EFG1H23',1,2,NULL),
(26,'2026-11-22 09:30:00',NULL,'PQR6S78',1,3,NULL),
(27,'2026-11-22 10:00:00',NULL,'STU7V89',1,1,NULL),
(28,'2026-11-22 10:30:00',NULL,'VWX8Y90',1,2,NULL),
(29,'2026-11-22 11:00:00','2026-11-22 13:30:00','ABC1D23',1,3,NULL),
(30,'2026-11-22 11:30:00','2026-11-22 13:00:00','DEF2G34',1,1,NULL);

-- Tarifa aplicada às estadias rotativas encerradas e abertas; estadias de mensalistas não recebem tarifa.
INSERT INTO estadia_tarifa (id_estadia,id_tarifa)
SELECT id_estadia, CASE WHEN date(data_hora_entrada) < '2026-11-01' THEN 1 ELSE 2 END
FROM estadia
WHERE id_estadia NOT IN (1,2,11,12,21,22,29,30);

-- Um pagamento para cada estadia rotativa encerrada.
INSERT INTO pagamento (id_pagamento,hora_pagamento,forma_pagamento,valor,data_pagamento,id_estadia,id_funcionario)
SELECT ROW_NUMBER() OVER (ORDER BY e.id_estadia), time(e.data_hora_saida),
       CASE (e.id_estadia % 4) WHEN 0 THEN 'Dinheiro' WHEN 1 THEN 'Débito' WHEN 2 THEN 'Crédito' ELSE 'PIX' END,
       t.valor_por_hora * CAST((julianday(e.data_hora_saida)-julianday(e.data_hora_entrada))*24 + 0.999999 AS INTEGER),
       date(e.data_hora_saida), e.id_estadia, e.id_funcionario
FROM estadia e
JOIN estadia_tarifa et ON et.id_estadia=e.id_estadia
JOIN tarifa t ON t.id_tarifa=et.id_tarifa
WHERE e.data_hora_saida IS NOT NULL;

INSERT INTO ocorrencia VALUES
(1,'2026-11-20 09:05:00','Dúvida','Cliente solicitou informação sobre cobrança.',3,1),
(2,'2026-11-20 10:10:00','Objeto perdido','Objeto encontrado no veículo.',5,2),
(3,'2026-11-21 08:45:00','Acesso','Conferência de identificação do mensalista.',11,3),
(4,'2026-11-21 11:10:00','Dúvida','Cliente questionou o horário de saída.',16,1),
(5,'2026-11-22 12:00:00','Objeto perdido','Chave localizada na área de atendimento.',24,2);
