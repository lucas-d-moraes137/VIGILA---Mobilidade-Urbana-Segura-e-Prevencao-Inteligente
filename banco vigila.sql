

CREATE DATABASE IF NOT EXISTS vigila CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE vigila;
SET NAMES utf8mb4;

SET FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS eventos_panico, alertas_urbanos, pontos_apoio, risco_horario, segmentos_via, contatos_confianca, usuarios;
SET FOREIGN_KEY_CHECKS=1;

CREATE TABLE usuarios (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(120) NOT NULL,
  telefone VARCHAR(20),
  email VARCHAR(120) UNIQUE,
  senha_hash VARCHAR(255),
  criado_em DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE contatos_confianca (
  id INT AUTO_INCREMENT PRIMARY KEY,
  usuario_id INT NOT NULL,
  nome VARCHAR(120) NOT NULL,
  telefone VARCHAR(20) NOT NULL,
  prioridade TINYINT DEFAULT 1,
  FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE
);

CREATE TABLE segmentos_via (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nome_via VARCHAR(150) NOT NULL,
  bairro VARCHAR(80),
  coordenadas_geojson JSON NOT NULL,
  tem_iluminacao TINYINT(1) DEFAULT 1
);

CREATE TABLE risco_horario (
  id INT AUTO_INCREMENT PRIMARY KEY,
  segmento_id INT NOT NULL,
  faixa_horaria ENUM('manha','tarde','noite','madrugada') NOT NULL,
  score_risco TINYINT UNSIGNED NOT NULL,
  fonte_dado VARCHAR(120),
  UNIQUE KEY uq_seg_faixa (segmento_id, faixa_horaria),
  FOREIGN KEY (segmento_id) REFERENCES segmentos_via(id) ON DELETE CASCADE
);

CREATE TABLE alertas_urbanos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  usuario_id INT,
  segmento_id INT NULL,
  tipo ENUM('poste_apagado','rua_deserta','movimentacao_suspeita','assalto_ocorrido') NOT NULL,
  latitude DOUBLE NOT NULL,
  longitude DOUBLE NOT NULL,
  confirmacoes INT DEFAULT 1,
  criado_em DATETIME DEFAULT CURRENT_TIMESTAMP,
  expira_em DATETIME NOT NULL,
  INDEX (expira_em)
);

CREATE TABLE pontos_apoio (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(150) NOT NULL,
  tipo ENUM('farmacia_24h','portaria','estacao','posto_policial') NOT NULL,
  latitude DOUBLE NOT NULL,
  longitude DOUBLE NOT NULL,
  horario_abertura TIME DEFAULT '00:00:00',
  horario_fechamento TIME DEFAULT '23:59:59'
);

CREATE TABLE eventos_panico (
  id INT AUTO_INCREMENT PRIMARY KEY,
  usuario_id INT NOT NULL,
  latitude DOUBLE,
  longitude DOUBLE,
  audio_url VARCHAR(255),
  status ENUM('ativo','encerrado') DEFAULT 'ativo',
  timestamp DATETIME DEFAULT CURRENT_TIMESTAMP,
  atualizado_em DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);


INSERT IGNORE INTO usuarios (id, nome, telefone, email, senha_hash, criado_em) VALUES
(1,'Usuário Teste','81999990000','teste@vigila.dev','$2b$10$HASH_FICTICIO_NAO_USAR_EM_PRODUCAO_01','2026-05-08 14:58:00'),
(2,'Mariana Albuquerque','81999990001','mariana.albuquerque@exemplo.dev','$2b$10$HASH_FICTICIO_NAO_USAR_EM_PRODUCAO_02','2026-02-22 13:43:00'),
(3,'João Pedro Cavalcanti','81999990002','joao.pedro.cavalcanti@exemplo.dev','$2b$10$HASH_FICTICIO_NAO_USAR_EM_PRODUCAO_03','2026-09-05 12:05:00'),
(4,'Beatriz Nascimento','81999990003','beatriz.nascimento@exemplo.dev','$2b$10$HASH_FICTICIO_NAO_USAR_EM_PRODUCAO_04','2026-04-27 09:45:00'),
(5,'Carlos Eduardo Lima','81999990004','carlos.eduardo.lima@exemplo.dev','$2b$10$HASH_FICTICIO_NAO_USAR_EM_PRODUCAO_05','2026-06-04 21:08:00'),
(6,'Fernanda Barros','81999990005','fernanda.barros@exemplo.dev','$2b$10$HASH_FICTICIO_NAO_USAR_EM_PRODUCAO_06','2026-10-18 19:58:00'),
(7,'Rafael Tavares','81999990006','rafael.tavares@exemplo.dev','$2b$10$HASH_FICTICIO_NAO_USAR_EM_PRODUCAO_07','2026-05-16 11:17:00'),
(8,'Juliana Monteiro','81999990007','juliana.monteiro@exemplo.dev','$2b$10$HASH_FICTICIO_NAO_USAR_EM_PRODUCAO_08','2026-05-12 13:20:00'),
(9,'Lucas Andrade','81999990008','lucas.andrade@exemplo.dev','$2b$10$HASH_FICTICIO_NAO_USAR_EM_PRODUCAO_09','2026-02-15 13:27:00'),
(10,'Camila Siqueira','81999990009','camila.siqueira@exemplo.dev','$2b$10$HASH_FICTICIO_NAO_USAR_EM_PRODUCAO_10','2026-05-14 10:39:00'),
(11,'Thiago Pessoa','81999990010','thiago.pessoa@exemplo.dev','$2b$10$HASH_FICTICIO_NAO_USAR_EM_PRODUCAO_11','2026-03-18 07:21:00'),
(12,'Larissa Medeiros','81999990011','larissa.medeiros@exemplo.dev','$2b$10$HASH_FICTICIO_NAO_USAR_EM_PRODUCAO_12','2026-05-11 12:41:00'),
(13,'Gabriel Bezerra','81999990012','gabriel.bezerra@exemplo.dev','$2b$10$HASH_FICTICIO_NAO_USAR_EM_PRODUCAO_13','2026-02-15 07:27:00'),
(14,'Aline Guimarães','81999990013','aline.guimaraes@exemplo.dev','$2b$10$HASH_FICTICIO_NAO_USAR_EM_PRODUCAO_14','2026-02-19 09:11:00'),
(15,'Pedro Henrique Sá','81999990014','pedro.henrique.sa@exemplo.dev','$2b$10$HASH_FICTICIO_NAO_USAR_EM_PRODUCAO_15','2026-06-26 09:51:00'),
(16,'Natália Cordeiro','81999990015','natalia.cordeiro@exemplo.dev','$2b$10$HASH_FICTICIO_NAO_USAR_EM_PRODUCAO_16','2026-04-11 10:42:00'),
(17,'Felipe Arruda','81999990016','felipe.arruda@exemplo.dev','$2b$10$HASH_FICTICIO_NAO_USAR_EM_PRODUCAO_17','2026-03-13 14:28:00'),
(18,'Isabela Furtado','81999990017','isabela.furtado@exemplo.dev','$2b$10$HASH_FICTICIO_NAO_USAR_EM_PRODUCAO_18','2026-11-03 22:07:00'),
(19,'Diego Valença','81999990018','diego.valenca@exemplo.dev','$2b$10$HASH_FICTICIO_NAO_USAR_EM_PRODUCAO_19','2026-05-25 07:47:00'),
(20,'Renata Melo','81999990019','renata.melo@exemplo.dev','$2b$10$HASH_FICTICIO_NAO_USAR_EM_PRODUCAO_20','2026-09-19 22:59:00');

INSERT INTO contatos_confianca (usuario_id, nome, telefone, prioridade) VALUES
(1,'Contato Teste','81988880004',1),
(1,'Vizinha Dona Lúcia','81988880005',2),
(1,'Irmão','81988880006',3),
(2,'Pai','81988880007',1),
(2,'Irmã','81988880008',2),
(3,'Tio Sérgio','81988880010',1),
(3,'Avó','81988880011',2),
(4,'Namorado(a)','81988880013',1),
(4,'Mãe','81988880014',2),
(5,'Mãe','81988880016',1),
(5,'Avó','81988880017',2),
(5,'Irmã','81988880018',3),
(6,'Irmã','81988880019',1),
(6,'Namorado(a)','81988880020',2),
(7,'Avó','81988880022',1),
(7,'Irmã','81988880023',2),
(7,'Namorado(a)','81988880024',3),
(8,'Mãe','81988880025',1),
(8,'Amiga Carol','81988880026',2),
(9,'Irmã','81988880028',1),
(9,'Avó','81988880029',2),
(10,'Vizinha Dona Lúcia','81988880031',1),
(10,'Namorado(a)','81988880032',2),
(10,'Namorado(a)','81988880033',3),
(11,'Tio Sérgio','81988880034',1),
(11,'Mãe','81988880035',2),
(11,'Pai','81988880036',3),
(12,'Avó','81988880037',1),
(12,'Pai','81988880038',2),
(12,'Namorado(a)','81988880039',3),
(13,'Avó','81988880040',1),
(13,'Irmão','81988880041',2),
(14,'Irmã','81988880043',1),
(14,'Pai','81988880044',2),
(15,'Colega de trabalho','81988880046',1),
(15,'Pai','81988880047',2),
(15,'Tio Sérgio','81988880048',3),
(16,'Irmão','81988880049',1),
(16,'Namorado(a)','81988880050',2),
(16,'Mãe','81988880051',3),
(17,'Namorado(a)','81988880052',1),
(17,'Avó','81988880053',2),
(17,'Vizinha Dona Lúcia','81988880054',3),
(18,'Tio Sérgio','81988880055',1),
(18,'Colega de trabalho','81988880056',2),
(19,'Namorado(a)','81988880058',1),
(19,'Irmã','81988880059',2),
(20,'Namorado(a)','81988880061',1),
(20,'Vizinha Dona Lúcia','81988880062',2);

INSERT IGNORE INTO segmentos_via (id, nome_via, bairro, coordenadas_geojson, tem_iluminacao) VALUES
(1,'Rua do Bom Jesus','Bairro do Recife','{"type":"LineString","coordinates":[[-34.8722,-8.0632],[-34.871,-8.0627],[-34.8698,-8.0622]]}',1),
(2,'Av. Cruz Cabugá','Santo Amaro','{"type":"LineString","coordinates":[[-34.8795,-8.0488],[-34.878,-8.0495],[-34.8765,-8.0503]]}',0),
(3,'Av. Dantas Barreto','São José','{"type":"LineString","coordinates":[[-34.8815,-8.064],[-34.88,-8.0648],[-34.8785,-8.0655]]}',1),
(4,'Rua da Aurora','Boa Vista','{"type":"LineString","coordinates":[[-34.877,-8.062],[-34.879,-8.06],[-34.881,-8.058],[-34.883,-8.056]]}',1),
(5,'Av. Conde da Boa Vista','Boa Vista','{"type":"LineString","coordinates":[[-34.884,-8.063],[-34.8857,-8.0613],[-34.8873,-8.0597],[-34.889,-8.058]]}',1),
(6,'Av. Boa Viagem','Boa Viagem','{"type":"LineString","coordinates":[[-34.896,-8.119],[-34.895,-8.1237],[-34.894,-8.1283],[-34.893,-8.133]]}',1),
(7,'Rua Padre Carapuceiro','Boa Viagem','{"type":"LineString","coordinates":[[-34.894,-8.117],[-34.8952,-8.1194],[-34.8964,-8.1216],[-34.8975,-8.124]]}',1),
(8,'Av. Domingos Ferreira','Pina','{"type":"LineString","coordinates":[[-34.887,-8.099],[-34.8877,-8.1017],[-34.8884,-8.1044],[-34.889,-8.107]]}',1),
(9,'Av. Rosa e Silva','Graças','{"type":"LineString","coordinates":[[-34.899,-8.046],[-34.901,-8.044],[-34.903,-8.042],[-34.905,-8.04]]}',1),
(10,'Av. 17 de Agosto','Casa Forte','{"type":"LineString","coordinates":[[-34.918,-8.036],[-34.9196,-8.034],[-34.9213,-8.032],[-34.923,-8.03]]}',1),
(11,'Av. Caxangá','Cordeiro','{"type":"LineString","coordinates":[[-34.925,-8.043],[-34.93,-8.0417],[-34.935,-8.0403],[-34.94,-8.039]]}',0),
(12,'Rua do Hospício','Boa Vista','{"type":"LineString","coordinates":[[-34.883,-8.057],[-34.8822,-8.0562],[-34.8814,-8.0553],[-34.8805,-8.0545]]}',0),
(13,'Av. Norte','Tamarineira','{"type":"LineString","coordinates":[[-34.896,-8.03],[-34.8953,-8.0266],[-34.8947,-8.0233],[-34.894,-8.02]]}',1),
(14,'Rua Imperial','São José','{"type":"LineString","coordinates":[[-34.88,-8.068],[-34.884,-8.07],[-34.888,-8.072],[-34.892,-8.074]]}',0),
(15,'Av. Guararapes','Santo Antônio','{"type":"LineString","coordinates":[[-34.879,-8.064],[-34.8783,-8.0627],[-34.8776,-8.0613],[-34.877,-8.06]]}',1),
(16,'Av. Recife','Afogados','{"type":"LineString","coordinates":[[-34.904,-8.083],[-34.907,-8.0853],[-34.91,-8.0877],[-34.913,-8.09]]}',0),
(17,'Rua do Espinheiro','Espinheiro','{"type":"LineString","coordinates":[[-34.894,-8.036],[-34.8926,-8.0374],[-34.8914,-8.0387],[-34.89,-8.04]]}',1),
(18,'Av. Mascarenhas de Morais','Imbiribeira','{"type":"LineString","coordinates":[[-34.915,-8.1],[-34.9134,-8.1033],[-34.9116,-8.1066],[-34.91,-8.11]]}',0),
(19,'Rua Benfica','Madalena','{"type":"LineString","coordinates":[[-34.91,-8.052],[-34.9076,-8.0533],[-34.9054,-8.0546],[-34.903,-8.056]]}',1),
(20,'Rua da Concórdia','São José','{"type":"LineString","coordinates":[[-34.876,-8.069],[-34.8783,-8.07],[-34.8806,-8.071],[-34.883,-8.072]]}',0);

INSERT IGNORE INTO risco_horario (segmento_id, faixa_horaria, score_risco, fonte_dado) VALUES
(1,'manha',17,'dados fictícios'),
(1,'tarde',14,'dados fictícios'),
(1,'noite',34,'dados fictícios'),
(1,'madrugada',41,'dados fictícios'),
(2,'manha',20,'dados fictícios'),
(2,'tarde',33,'dados fictícios'),
(2,'noite',64,'dados fictícios'),
(2,'madrugada',84,'dados fictícios'),
(3,'manha',20,'dados fictícios'),
(3,'tarde',27,'dados fictícios'),
(3,'noite',42,'dados fictícios'),
(3,'madrugada',53,'dados fictícios'),
(4,'manha',18,'dados fictícios'),
(4,'tarde',22,'dados fictícios'),
(4,'noite',40,'dados fictícios'),
(4,'madrugada',49,'dados fictícios'),
(5,'manha',16,'dados fictícios'),
(5,'tarde',20,'dados fictícios'),
(5,'noite',48,'dados fictícios'),
(5,'madrugada',56,'dados fictícios'),
(6,'manha',14,'dados fictícios'),
(6,'tarde',14,'dados fictícios'),
(6,'noite',34,'dados fictícios'),
(6,'madrugada',46,'dados fictícios'),
(7,'manha',7,'dados fictícios'),
(7,'tarde',19,'dados fictícios'),
(7,'noite',29,'dados fictícios'),
(7,'madrugada',32,'dados fictícios'),
(8,'manha',18,'dados fictícios'),
(8,'tarde',19,'dados fictícios'),
(8,'noite',35,'dados fictícios'),
(8,'madrugada',47,'dados fictícios'),
(9,'manha',13,'dados fictícios'),
(9,'tarde',15,'dados fictícios'),
(9,'noite',22,'dados fictícios'),
(9,'madrugada',35,'dados fictícios'),
(10,'manha',11,'dados fictícios'),
(10,'tarde',10,'dados fictícios'),
(10,'noite',20,'dados fictícios'),
(10,'madrugada',28,'dados fictícios'),
(11,'manha',20,'dados fictícios'),
(11,'tarde',33,'dados fictícios'),
(11,'noite',62,'dados fictícios'),
(11,'madrugada',82,'dados fictícios'),
(12,'manha',23,'dados fictícios'),
(12,'tarde',23,'dados fictícios'),
(12,'noite',60,'dados fictícios'),
(12,'madrugada',74,'dados fictícios'),
(13,'manha',16,'dados fictícios'),
(13,'tarde',23,'dados fictícios'),
(13,'noite',41,'dados fictícios'),
(13,'madrugada',44,'dados fictícios'),
(14,'manha',27,'dados fictícios'),
(14,'tarde',35,'dados fictícios'),
(14,'noite',72,'dados fictícios'),
(14,'madrugada',92,'dados fictícios'),
(15,'manha',12,'dados fictícios'),
(15,'tarde',26,'dados fictícios'),
(15,'noite',45,'dados fictícios'),
(15,'madrugada',49,'dados fictícios'),
(16,'manha',26,'dados fictícios'),
(16,'tarde',40,'dados fictícios'),
(16,'noite',80,'dados fictícios'),
(16,'madrugada',97,'dados fictícios'),
(17,'manha',10,'dados fictícios'),
(17,'tarde',11,'dados fictícios'),
(17,'noite',24,'dados fictícios'),
(17,'madrugada',32,'dados fictícios'),
(18,'manha',20,'dados fictícios'),
(18,'tarde',28,'dados fictícios'),
(18,'noite',70,'dados fictícios'),
(18,'madrugada',85,'dados fictícios'),
(19,'manha',16,'dados fictícios'),
(19,'tarde',20,'dados fictícios'),
(19,'noite',34,'dados fictícios'),
(19,'madrugada',39,'dados fictícios'),
(20,'manha',25,'dados fictícios'),
(20,'tarde',37,'dados fictícios'),
(20,'noite',73,'dados fictícios'),
(20,'madrugada',91,'dados fictícios');

INSERT INTO pontos_apoio (nome, tipo, latitude, longitude, horario_abertura, horario_fechamento) VALUES
('Estação Central do Metrô (fictício)','estacao',-8.0636,-34.8749,'05:00:00','23:00:00'),
('Estação Joana Bezerra (fictício)','estacao',-8.0731,-34.8858,'05:00:00','23:00:00'),
('Estação Largo da Paz (fictício)','estacao',-8.0925,-34.9,'05:00:00','23:00:00'),
('Farmácia Saúde Já 24h','farmacia_24h',-8.05,-34.877,'00:00:00','23:59:59'),
('Farmácia Popular Madrugada','farmacia_24h',-8.1215,-34.8945,'00:00:00','23:59:59'),
('Drogaria Boa Viagem 24h','farmacia_24h',-8.101,-34.888,'00:00:00','23:59:59'),
('Farmácia Rosa e Silva 24h','farmacia_24h',-8.043,-34.902,'00:00:00','23:59:59'),
('Posto Policial Santo Amaro','posto_policial',-8.0645,-34.879,'00:00:00','23:59:59'),
('Base Comunitária Boa Vista','posto_policial',-8.0585,-34.8855,'00:00:00','23:59:59'),
('Posto Policial Boa Viagem Orla','posto_policial',-8.126,-34.894,'00:00:00','23:59:59'),
('Base Comunitária Afogados','posto_policial',-8.086,-34.907,'00:00:00','23:59:59'),
('Portaria Edifício Atlântico','portaria',-8.119,-34.895,'00:00:00','23:59:59'),
('Portaria Residencial Capibaribe','portaria',-8.06,-34.881,'06:00:00','22:00:00'),
('Portaria Condomínio Jardim das Graças','portaria',-8.045,-34.9,'00:00:00','23:59:59'),
('Portaria Ed. Casa Forte Plaza','portaria',-8.034,-34.92,'06:00:00','23:00:00'),
('Posto Policial Cordeiro','posto_policial',-8.042,-34.93,'00:00:00','23:59:59');

INSERT INTO alertas_urbanos (usuario_id, segmento_id, tipo, latitude, longitude, confirmacoes, criado_em, expira_em) VALUES
(15,3,'poste_apagado',-8.063895,-34.881611,1,NOW() - INTERVAL 1274 MINUTE,NOW() - INTERVAL 1274 MINUTE + INTERVAL 48 HOUR),
(16,11,'assalto_ocorrido',-8.040475,-34.934368,2,NOW() - INTERVAL 252 MINUTE,NOW() - INTERVAL 252 MINUTE + INTERVAL 24 HOUR),
(7,8,'assalto_ocorrido',-8.103133,-34.887901,1,NOW() - INTERVAL 717 MINUTE,NOW() - INTERVAL 717 MINUTE + INTERVAL 24 HOUR),
(11,9,'assalto_ocorrido',-8.044081,-34.90092,6,NOW() - INTERVAL 134 MINUTE,NOW() - INTERVAL 134 MINUTE + INTERVAL 24 HOUR),
(12,4,'poste_apagado',-8.05875,-34.88022,3,NOW() - INTERVAL 1158 MINUTE,NOW() - INTERVAL 1158 MINUTE + INTERVAL 48 HOUR),
(13,6,'assalto_ocorrido',-8.123836,-34.89501,3,NOW() - INTERVAL 943 MINUTE,NOW() - INTERVAL 943 MINUTE + INTERVAL 24 HOUR),
(6,20,'poste_apagado',-8.071255,-34.881244,2,NOW() - INTERVAL 383 MINUTE,NOW() - INTERVAL 383 MINUTE + INTERVAL 48 HOUR),
(17,11,'poste_apagado',-8.040224,-34.935859,2,NOW() - INTERVAL 1107 MINUTE,NOW() - INTERVAL 1107 MINUTE + INTERVAL 48 HOUR),
(9,7,'rua_deserta',-8.123909,-34.897483,3,NOW() - INTERVAL 275 MINUTE,NOW() - INTERVAL 275 MINUTE + INTERVAL 12 HOUR),
(6,20,'poste_apagado',-8.070336,-34.879538,1,NOW() - INTERVAL 523 MINUTE,NOW() - INTERVAL 523 MINUTE + INTERVAL 48 HOUR),
(2,8,'movimentacao_suspeita',-8.09959,-34.886968,6,NOW() - INTERVAL 200 MINUTE,NOW() - INTERVAL 200 MINUTE + INTERVAL 6 HOUR),
(18,18,'poste_apagado',-8.106877,-34.911479,2,NOW() - INTERVAL 485 MINUTE,NOW() - INTERVAL 485 MINUTE + INTERVAL 48 HOUR),
(5,11,'movimentacao_suspeita',-8.039141,-34.939748,6,NOW() - INTERVAL 119 MINUTE,NOW() - INTERVAL 119 MINUTE + INTERVAL 6 HOUR),
(7,14,'poste_apagado',-8.068581,-34.88155,6,NOW() - INTERVAL 242 MINUTE,NOW() - INTERVAL 242 MINUTE + INTERVAL 48 HOUR),
(11,15,'movimentacao_suspeita',-8.063797,-34.878701,4,NOW() - INTERVAL 270 MINUTE,NOW() - INTERVAL 270 MINUTE + INTERVAL 6 HOUR),
(11,6,'movimentacao_suspeita',-8.123326,-34.895106,3,NOW() - INTERVAL 149 MINUTE,NOW() - INTERVAL 149 MINUTE + INTERVAL 6 HOUR),
(8,6,'assalto_ocorrido',-8.126285,-34.894412,1,NOW() - INTERVAL 811 MINUTE,NOW() - INTERVAL 811 MINUTE + INTERVAL 24 HOUR),
(7,13,'poste_apagado',-8.022983,-34.894643,6,NOW() - INTERVAL 1535 MINUTE,NOW() - INTERVAL 1535 MINUTE + INTERVAL 48 HOUR),
(14,8,'movimentacao_suspeita',-8.103314,-34.888142,4,NOW() - INTERVAL 156 MINUTE,NOW() - INTERVAL 156 MINUTE + INTERVAL 6 HOUR),
(20,17,'rua_deserta',-8.037785,-34.892118,3,NOW() - INTERVAL 172 MINUTE,NOW() - INTERVAL 172 MINUTE + INTERVAL 12 HOUR),
(4,15,'assalto_ocorrido',-8.062808,-34.878386,6,NOW() - INTERVAL 988 MINUTE,NOW() - INTERVAL 988 MINUTE + INTERVAL 24 HOUR),
(11,17,'movimentacao_suspeita',-8.037543,-34.892466,2,NOW() - INTERVAL 95 MINUTE,NOW() - INTERVAL 95 MINUTE + INTERVAL 6 HOUR),
(6,18,'assalto_ocorrido',-8.109411,-34.910098,4,NOW() - INTERVAL 28711 MINUTE,NOW() - INTERVAL 28711 MINUTE + INTERVAL 24 HOUR),
(18,13,'movimentacao_suspeita',-8.028281,-34.895833,5,NOW() - INTERVAL 12833 MINUTE,NOW() - INTERVAL 12833 MINUTE + INTERVAL 6 HOUR),
(6,9,'movimentacao_suspeita',-8.044621,-34.900556,5,NOW() - INTERVAL 18215 MINUTE,NOW() - INTERVAL 18215 MINUTE + INTERVAL 6 HOUR),
(2,13,'movimentacao_suspeita',-8.020597,-34.894271,5,NOW() - INTERVAL 7921 MINUTE,NOW() - INTERVAL 7921 MINUTE + INTERVAL 6 HOUR),
(16,7,'poste_apagado',-8.123737,-34.897562,1,NOW() - INTERVAL 13592 MINUTE,NOW() - INTERVAL 13592 MINUTE + INTERVAL 48 HOUR),
(7,3,'assalto_ocorrido',-8.064615,-34.880491,1,NOW() - INTERVAL 17306 MINUTE,NOW() - INTERVAL 17306 MINUTE + INTERVAL 24 HOUR),
(17,3,'assalto_ocorrido',-8.065297,-34.878587,4,NOW() - INTERVAL 23433 MINUTE,NOW() - INTERVAL 23433 MINUTE + INTERVAL 24 HOUR),
(10,17,'rua_deserta',-8.038456,-34.891521,5,NOW() - INTERVAL 16144 MINUTE,NOW() - INTERVAL 16144 MINUTE + INTERVAL 12 HOUR),
(9,5,'assalto_ocorrido',-8.059915,-34.886873,2,NOW() - INTERVAL 8807 MINUTE,NOW() - INTERVAL 8807 MINUTE + INTERVAL 24 HOUR),
(8,4,'rua_deserta',-8.059071,-34.879953,2,NOW() - INTERVAL 14639 MINUTE,NOW() - INTERVAL 14639 MINUTE + INTERVAL 12 HOUR),
(12,2,'movimentacao_suspeita',-8.049598,-34.878198,1,NOW() - INTERVAL 23183 MINUTE,NOW() - INTERVAL 23183 MINUTE + INTERVAL 6 HOUR),
(4,16,'rua_deserta',-8.084089,-34.905263,5,NOW() - INTERVAL 6242 MINUTE,NOW() - INTERVAL 6242 MINUTE + INTERVAL 12 HOUR);

INSERT INTO eventos_panico (usuario_id, latitude, longitude, audio_url, status, timestamp) VALUES
(2,-8.044914,-34.900086,NULL,'ativo',NOW() - INTERVAL 3 MINUTE),
(19,-8.064447,-34.880606,NULL,'encerrado',NOW() - INTERVAL 39307 MINUTE),
(11,-8.061336,-34.885664,NULL,'encerrado',NOW() - INTERVAL 1919 MINUTE),
(13,-8.061688,-34.877844,NULL,'encerrado',NOW() - INTERVAL 3415 MINUTE),
(17,-8.102581,-34.887895,'https://exemplo.dev/audios/panico_005.mp3','encerrado',NOW() - INTERVAL 30611 MINUTE),
(1,-8.120796,-34.895898,NULL,'encerrado',NOW() - INTERVAL 11694 MINUTE),
(9,-8.062875,-34.87142,'https://exemplo.dev/audios/panico_007.mp3','encerrado',NOW() - INTERVAL 31809 MINUTE),
(16,-8.061773,-34.877227,'https://exemplo.dev/audios/panico_008.mp3','encerrado',NOW() - INTERVAL 43707 MINUTE),
(5,-8.04204,-34.90296,'https://exemplo.dev/audios/panico_009.mp3','encerrado',NOW() - INTERVAL 37943 MINUTE),
(12,-8.064466,-34.880568,NULL,'encerrado',NOW() - INTERVAL 42221 MINUTE);




-- 4.1 Todas as ruas com iluminação e score de risco por faixa horária (visão geral)
SELECT s.id, s.nome_via, s.bairro,
       IF(s.tem_iluminacao, 'Sim', 'Não') AS iluminacao,
       MAX(IF(r.faixa_horaria='manha',     r.score_risco, NULL)) AS manha,
       MAX(IF(r.faixa_horaria='tarde',     r.score_risco, NULL)) AS tarde,
       MAX(IF(r.faixa_horaria='noite',     r.score_risco, NULL)) AS noite,
       MAX(IF(r.faixa_horaria='madrugada', r.score_risco, NULL)) AS madrugada
FROM segmentos_via s
JOIN risco_horario r ON r.segmento_id = s.id
GROUP BY s.id, s.nome_via, s.bairro, s.tem_iluminacao
ORDER BY s.id;

-- 4.2 Top 5 ruas mais arriscadas de madrugada
SELECT s.nome_via, s.bairro, r.score_risco
FROM risco_horario r
JOIN segmentos_via s ON s.id = r.segmento_id
WHERE r.faixa_horaria = 'madrugada'
ORDER BY r.score_risco DESC
LIMIT 5;

-- 4.3 Ruas sem iluminação com risco alto (>= 60) à noite
SELECT s.nome_via, s.bairro, r.score_risco AS score_noite
FROM segmentos_via s
JOIN risco_horario r ON r.segmento_id = s.id AND r.faixa_horaria = 'noite'
WHERE s.tem_iluminacao = 0 AND r.score_risco >= 60
ORDER BY r.score_risco DESC;

-- 4.4 Risco médio por bairro e faixa horária
SELECT s.bairro, r.faixa_horaria, ROUND(AVG(r.score_risco), 1) AS risco_medio
FROM segmentos_via s
JOIN risco_horario r ON r.segmento_id = s.id
GROUP BY s.bairro, r.faixa_horaria
ORDER BY s.bairro, FIELD(r.faixa_horaria, 'manha', 'tarde', 'noite', 'madrugada');

-- 4.5 Alertas ativos (não expirados) com a rua e o tempo restante
SELECT a.id, a.tipo, s.nome_via, s.bairro, a.confirmacoes,
       a.criado_em, a.expira_em,
       TIMESTAMPDIFF(MINUTE, NOW(), a.expira_em) AS minutos_restantes
FROM alertas_urbanos a
LEFT JOIN segmentos_via s ON s.id = a.segmento_id
WHERE a.expira_em > NOW()
ORDER BY a.criado_em DESC;

-- 4.6 Alertas ativos por tipo, com total de confirmações
SELECT tipo, COUNT(*) AS qtd_alertas, SUM(confirmacoes) AS total_confirmacoes
FROM alertas_urbanos
WHERE expira_em > NOW()
GROUP BY tipo
ORDER BY qtd_alertas DESC;

-- 4.7 Alertas confirmados (>= 2 confirmações), os que pesam no cálculo de rotas (RN03)
SELECT a.id, a.tipo, s.nome_via, a.confirmacoes, a.latitude, a.longitude
FROM alertas_urbanos a
LEFT JOIN segmentos_via s ON s.id = a.segmento_id
WHERE a.expira_em > NOW() AND a.confirmacoes >= 2
ORDER BY a.confirmacoes DESC;

-- 4.8 Ruas com mais alertas (histórico completo)
SELECT s.nome_via, s.bairro, COUNT(a.id) AS total_alertas
FROM segmentos_via s
LEFT JOIN alertas_urbanos a ON a.segmento_id = s.id
GROUP BY s.id, s.nome_via, s.bairro
ORDER BY total_alertas DESC, s.nome_via
LIMIT 10;

-- 4.9 Ponto de apoio ABERTO mais próximo de uma coordenada (Haversine, em metros)
--     Troque as coordenadas em @lat / @lng pela posição desejada.
SET @lat = -8.0640, @lng = -34.8760;
SELECT p.nome, p.tipo, p.horario_abertura, p.horario_fechamento,
       ROUND(6371000 * 2 * ASIN(SQRT(
         POWER(SIN(RADIANS(p.latitude - @lat) / 2), 2) +
         COS(RADIANS(@lat)) * COS(RADIANS(p.latitude)) *
         POWER(SIN(RADIANS(p.longitude - @lng) / 2), 2)))) AS distancia_m
FROM pontos_apoio p
WHERE CURTIME() BETWEEN p.horario_abertura AND p.horario_fechamento
ORDER BY distancia_m
LIMIT 3;

-- 4.10 Pontos de apoio por tipo
SELECT tipo, COUNT(*) AS qtd
FROM pontos_apoio
GROUP BY tipo;

-- 4.11 Usuários e seus contatos de confiança (em ordem de prioridade)
SELECT u.id, u.nome, u.email,
       GROUP_CONCAT(CONCAT(c.nome, ' (', c.telefone, ')') ORDER BY c.prioridade SEPARATOR ' | ') AS contatos
FROM usuarios u
LEFT JOIN contatos_confianca c ON c.usuario_id = u.id
GROUP BY u.id, u.nome, u.email
ORDER BY u.id;

-- 4.12 Usuários sem nenhum contato de confiança cadastrado
SELECT u.id, u.nome
FROM usuarios u
LEFT JOIN contatos_confianca c ON c.usuario_id = u.id
WHERE c.id IS NULL;

-- 4.13 Eventos de pânico com nome do usuário e contato prioritário (para notificação)
SELECT e.id, e.status, e.timestamp, u.nome AS usuario,
       e.latitude, e.longitude, e.audio_url,
       (SELECT CONCAT(c.nome, ' - ', c.telefone)
          FROM contatos_confianca c
         WHERE c.usuario_id = u.id
         ORDER BY c.prioridade LIMIT 1) AS contato_prioritario
FROM eventos_panico e
JOIN usuarios u ON u.id = e.usuario_id
ORDER BY e.timestamp DESC;

-- 4.14 Resumo geral do banco
SELECT 'usuarios' AS tabela, COUNT(*) AS linhas FROM usuarios
UNION ALL SELECT 'contatos_confianca', COUNT(*) FROM contatos_confianca
UNION ALL SELECT 'segmentos_via', COUNT(*) FROM segmentos_via
UNION ALL SELECT 'risco_horario', COUNT(*) FROM risco_horario
UNION ALL SELECT 'pontos_apoio', COUNT(*) FROM pontos_apoio
UNION ALL SELECT 'alertas_urbanos', COUNT(*) FROM alertas_urbanos
UNION ALL SELECT 'eventos_panico', COUNT(*) FROM eventos_panico;