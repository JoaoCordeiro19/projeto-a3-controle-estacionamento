PRAGMA foreign_keys = ON;

CREATE TABLE estacionamento (
  id_estacionamento INTEGER PRIMARY KEY,
  nome TEXT NOT NULL,
  endereco TEXT NOT NULL,
  capacidade_maxima INTEGER NOT NULL CHECK (capacidade_maxima > 0)
);

CREATE TABLE cliente (
  id_cliente INTEGER PRIMARY KEY,
  nome TEXT NOT NULL,
  cpf TEXT NOT NULL UNIQUE CHECK (length(cpf) = 11),
  telefone TEXT,
  email TEXT
);

CREATE TABLE funcionario (
  id_funcionario INTEGER PRIMARY KEY,
  nome TEXT NOT NULL,
  cargo TEXT NOT NULL,
  telefone TEXT,
  email TEXT
);

CREATE TABLE loja_conveniada (
  id_loja INTEGER PRIMARY KEY,
  nome TEXT NOT NULL UNIQUE
);

CREATE TABLE veiculo (
  placa TEXT PRIMARY KEY CHECK (length(placa) BETWEEN 7 AND 8),
  cor TEXT NOT NULL,
  ano INTEGER NOT NULL CHECK (ano BETWEEN 1950 AND 2100),
  id_cliente INTEGER,
  cod_modelo INTEGER NOT NULL,
  FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente),
  FOREIGN KEY (cod_modelo) REFERENCES modelo(cod_modelo)
);

CREATE TABLE tarifa (
  id_tarifa INTEGER PRIMARY KEY,
  valor_por_hora REAL NOT NULL CHECK (valor_por_hora > 0),
  inicio_vigencia TEXT NOT NULL,
  fim_vigencia TEXT,
  CHECK (fim_vigencia IS NULL OR fim_vigencia >= inicio_vigencia),
  UNIQUE (inicio_vigencia)
);

CREATE TABLE estadia (
  id_estadia INTEGER PRIMARY KEY,
  data_hora_entrada TEXT NOT NULL,
  data_hora_saida TEXT,
  placa TEXT NOT NULL,
  id_estacionamento INTEGER NOT NULL DEFAULT 1,
  id_funcionario INTEGER NOT NULL,
  id_loja INTEGER,
  CHECK (data_hora_saida IS NULL OR data_hora_saida > data_hora_entrada),
  FOREIGN KEY (placa) REFERENCES veiculo(placa),
  FOREIGN KEY (id_estacionamento) REFERENCES estacionamento(id_estacionamento),
  FOREIGN KEY (id_funcionario) REFERENCES funcionario(id_funcionario),
  FOREIGN KEY (id_loja) REFERENCES loja_conveniada(id_loja)
);

CREATE TABLE contrato (
  id_contrato INTEGER PRIMARY KEY,
  data_inicio TEXT NOT NULL,
  data_fim TEXT,
  valor_mensal REAL NOT NULL CHECK (valor_mensal > 0),
  id_cliente INTEGER NOT NULL,
  placa TEXT NOT NULL,
  id_estadia INTEGER,
  CHECK (data_fim IS NULL OR data_fim >= data_inicio),
  FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente),
  FOREIGN KEY (placa) REFERENCES veiculo(placa),
  FOREIGN KEY (id_estadia) REFERENCES estadia(id_estadia)
);

CREATE TABLE estadia_tarifa (
  id_estadia INTEGER NOT NULL,
  id_tarifa INTEGER NOT NULL,
  PRIMARY KEY (id_estadia, id_tarifa),
  UNIQUE (id_estadia),
  FOREIGN KEY (id_estadia) REFERENCES estadia(id_estadia),
  FOREIGN KEY (id_tarifa) REFERENCES tarifa(id_tarifa)
);

CREATE TABLE pagamento (
  id_pagamento INTEGER PRIMARY KEY,
  hora_pagamento TEXT NOT NULL,
  forma_pagamento TEXT NOT NULL CHECK (forma_pagamento IN ('Dinheiro','Débito','Crédito','PIX')),
  valor REAL NOT NULL CHECK (valor > 0),
  data_pagamento TEXT NOT NULL,
  id_estadia INTEGER NOT NULL UNIQUE,
  id_funcionario INTEGER NOT NULL,
  FOREIGN KEY (id_estadia) REFERENCES estadia(id_estadia),
  FOREIGN KEY (id_funcionario) REFERENCES funcionario(id_funcionario)
);

CREATE TABLE mensalidade (
  id_mensalidade INTEGER PRIMARY KEY,
  mes_competencia INTEGER NOT NULL CHECK (mes_competencia BETWEEN 1 AND 12),
  ano_competencia INTEGER NOT NULL,
  data_vencimento TEXT NOT NULL,
  data_pagamento TEXT,
  id_contrato INTEGER NOT NULL,
  UNIQUE (id_contrato, mes_competencia, ano_competencia),
  FOREIGN KEY (id_contrato) REFERENCES contrato(id_contrato)
);

CREATE TABLE ocorrencia (
  id_correncia INTEGER PRIMARY KEY,
  data_hora TEXT NOT NULL,
  tipo TEXT NOT NULL,
  descricao TEXT NOT NULL,
  id_estadia INTEGER NOT NULL,
  id_funcionario INTEGER NOT NULL,
  FOREIGN KEY (id_estadia) REFERENCES estadia(id_estadia),
  FOREIGN KEY (id_funcionario) REFERENCES funcionario(id_funcionario)
);

-- RN05: uma placa não pode ter duas estadias abertas simultaneamente.
CREATE UNIQUE INDEX uq_estadia_aberta_por_veiculo
ON estadia(placa) WHERE data_hora_saida IS NULL;

-- RN14: contratos do mesmo veículo não podem ter períodos sobrepostos.
CREATE TRIGGER trg_contrato_sem_sobreposicao
BEFORE INSERT ON contrato
WHEN EXISTS (
  SELECT 1 FROM contrato c
  WHERE c.placa = NEW.placa
    AND date(NEW.data_inicio) <= date(COALESCE(c.data_fim, '9999-12-31'))
    AND date(c.data_inicio) <= date(COALESCE(NEW.data_fim, '9999-12-31'))
)
BEGIN
  SELECT RAISE(ABORT, 'Contrato com período sobreposto para este veículo');
END;

CREATE TRIGGER trg_contrato_sem_sobreposicao_update
BEFORE UPDATE OF placa, data_inicio, data_fim ON contrato
WHEN EXISTS (
  SELECT 1 FROM contrato c
  WHERE c.placa = NEW.placa AND c.id_contrato <> NEW.id_contrato
    AND date(NEW.data_inicio) <= date(COALESCE(c.data_fim, '9999-12-31'))
    AND date(c.data_inicio) <= date(COALESCE(NEW.data_fim, '9999-12-31'))
)
BEGIN
  SELECT RAISE(ABORT, 'Contrato com período sobreposto para este veículo');
END;
