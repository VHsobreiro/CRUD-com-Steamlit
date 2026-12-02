-- -----------------------------------------------------
-- 1. A criação da tabela já nasce com a coluna necessária
-- -----------------------------------------------------
DROP TABLE IF EXISTS `alunos`;

CREATE TABLE `alunos` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(30) NOT NULL,
  `profissao` varchar(20) DEFAULT NULL,
  `nascimento` date DEFAULT NULL,
  `sexo` enum('M','F') DEFAULT NULL,
  `peso` decimal(5,2) DEFAULT NULL,
  `altura` decimal(3,2) DEFAULT NULL,
  `nacionalidade` varchar(20) DEFAULT 'Brasil',
  `cursopreferido` int DEFAULT NULL, -- Coluna adicionada AQUI
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=62 DEFAULT CHARSET=utf8mb3;

-- -----------------------------------------------------
-- 2. O INSERT agora contém o ID do curso no final de cada linha
-- -----------------------------------------------------
LOCK TABLES `alunos` WRITE;
/*!40000 ALTER TABLE `alunos` DISABLE KEYS */;
INSERT INTO `alunos` VALUES 
(1,'Daniel Morais','Auxiliar Administrat','1984-01-02','M',78.50,1.83,'Brasil',10), -- Excel
(2,'Talita Nascimento','Farmacêutico','1999-12-30','F',55.20,1.65,'Portugal',20), -- Segurança
(3,'Emerson Gabriel','Programador','1920-12-30','M',50.20,1.65,'Moçambique',5), -- Java
(4,'Lucas Damasceno','Auxiliar Administrat','1930-11-02','M',63.20,1.75,'Irlanda',7), -- Word
(5,'Leila Martins','Farmacêutico','1975-04-22','F',99.00,2.15,'Brasil',3), -- Photoshop
(6,'Letícia Neves','Programador','1999-12-03','F',87.00,2.00,'Brasil',8), -- Python
(7,'Janaína Couto','Auxiliar Administrat','1987-11-12','F',75.40,1.66,'EUA',10),
(8,'Carlisson Rosa','Professor','2010-08-01','M',78.22,1.98,'Brasil',2), -- Algoritmos
(9,'Jackson Telles','Programador','1999-01-23','M',55.75,1.33,'Portugal',4), -- PHP
(10,'Danilo Araujo','Dentista','1975-12-10','M',99.21,1.87,'EUA',18),
(11,'Andreia Delfino','Auxiliar Administrat','1975-07-01','F',48.64,1.54,'Irlanda',10),
(12,'Valter Vilmerson','Ator','1985-10-12','M',88.55,2.03,'Brasil',22), -- Premiere
(13,'Allan Silva','Programador','1993-11-11','M',76.99,1.55,'Brasil',6), -- MySQL
(14,'Rosana Kunz','Professor','1935-01-16','F',55.24,1.87,'Brasil',1),
(15,'Josiane Dutra','Empreendedor','1950-01-20','F',98.70,1.04,'Portugal',21), -- SEO
(16,'Elvis Schwarz','Dentista','2011-05-07','M',66.69,1.76,'EUA',18),
(17,'Paulo Narley','Auxiliar Administrat','1997-03-17','M',120.10,2.22,'Brasil',7),
(18,'Joade Assis','Médico','1930-12-01','M',65.88,1.78,'França',3),
(19,'Nara Matos','Programador','1978-03-17','F',65.90,1.33,'Brasil',29), -- PHP7
(20,'Marcos Dissotti','Empreendedor','2010-01-01','M',53.79,1.54,'Portugal',26), -- Magento
(21,'Ana Carolina Mendes','Ator','2000-12-15','F',88.30,1.54,'Brasil',23),
(22,'Guilherme de Sousa','Dentista','2001-05-18','M',132.70,1.97,'Moçambique',18),
(23,'Bruno Torres','Auxiliar Administrat','2000-01-30','M',44.65,1.65,'Brasil',10),
(24,'Yuji Homa','Empreendedor','1996-12-25','M',33.90,1.22,'Japão',21),
(25,'Raian Porto','Programador','1989-05-05','M',54.89,1.54,'Brasil',15), -- JavaScript
(26,'Paulo Batista','Ator','1999-03-15','M',110.12,1.87,'Portugal',3),
(27,'Monique Precivalli','Auxiliar Administrat','2013-12-30','F',48.20,1.22,'Brasil',7),
(28,'Herisson Silva','Auxiliar Administrat','1965-10-10','M',74.65,1.56,'EUA',10),
(29,'Tiago Ulisses','Dentista','1993-04-22','M',150.30,2.35,'Brasil',18),
(30,'Anderson Rafael','Programador','1989-12-01','M',64.22,1.44,'Irlanda',6),
(31,'Karine Ribeiro','Empreendedor','1988-10-01','F',42.10,1.65,'Brasil',24), -- WordPress
(32,'Roberto Luiz Debarba','Ator','2007-01-09','M',77.44,1.56,'Brasil',22),
(33,'Jarismar Andrade','Dentista','2000-06-23','F',63.70,1.33,'Brasil',18),
(34,'Janaina Oliveira','Professor','1955-03-12','F',52.90,1.76,'Canadá',1),
(35,'Márcio Mello','Programador','2011-11-20','M',54.11,1.55,'EUA',12), -- C++
(36,'Robson Rodolpho','Auxiliar Administrat','2000-08-08','M',110.10,1.76,'Brasil',10),
(37,'Daniele Moledo','Empreendedor','2006-08-11','F',101.30,1.99,'Brasil',21),
(38,'Neto Sophiate','Ator','1996-05-17','M',59.28,1.65,'Portugal',23),
(39,'Neriton Dias','Auxiliar Administrat','2009-10-30','M',48.99,1.29,'Brasil',7),
(40,'André Schmidt','Programador','1993-07-26','M',55.37,1.22,'Angola',13), -- C#
(41,'Isaias Buscarino','Dentista','2001-01-07','M',99.90,1.55,'Moçambique',18),
(42,'Rafael Guimma','Empreendedor','1968-04-11','M',88.88,1.54,'Brasil',24),
(43,'Ana Carolina Hernandes','Ator','1970-10-11','F',65.40,2.08,'EUA',22),
(44,'Luiz Paulo','Professor','1984-11-01','M',75.12,1.38,'Portugal',1),
(45,'Bruna Teles','Programador','1980-11-07','F',55.10,1.86,'Brasil',8), -- Python
(46,'Diogo Padilha','Auxiliar Administrat','2000-03-03','M',54.34,1.88,'Angola',10),
(47,'Bruno Miltersteiner','Dentista','1986-02-19','M',77.45,1.65,'Alemanha',18),
(48,'Elaine Nunes','Programador','1998-08-15','F',35.90,2.00,'Canadá',14), -- Android
(49,'Silvio Ricardo','Programador','2012-03-12','M',65.99,1.23,'EUA',5),
(50,'Denilson Barbosa da Silva','Empreendedor','2000-01-08','M',97.30,2.00,'Brasil',26),
(51,'Jucinei Teixeira','Professor','1977-11-22','F',44.80,1.76,'Portugal',1),
(52,'Bruna Santos','Auxiliar Administrat','1991-12-01','F',76.30,1.45,'Canadá',7),
(53,'André Vitebo','Médico','1970-07-01','M',44.11,1.55,'Brasil',3),
(54,'Andre Santini','Programador','1991-08-15','M',66.00,1.76,'Itália',9), -- POO
(55,'Ruan Valente','Programador','1998-03-19','M',101.90,1.76,'Canadá',17), -- Swift
(56,'Nailton Mauricio','Médico','1992-04-25','M',86.01,1.43,'EUA',3),
(57,'Rita Pontes','Professor','1999-09-02','F',54.10,1.35,'Angola',2),
(58,'Carlos Camargo','Programador','2005-02-22','M',124.65,1.33,'Brasil',6), -- MySQL
(59,'Philppe Oliveira','Auxiliar Administrat','2000-05-23','M',105.10,2.19,'Brasil',10),
(60,'Dayana Dias','Professor','1993-05-30','F',88.30,1.66,'Angola',1),
(61,'Silvana Albuquerque','Programador','1999-05-22','F',56.00,1.50,'Brasil',8); -- Python
/*!40000 ALTER TABLE `alunos` ENABLE KEYS */;
UNLOCK TABLES;

-- (Mantenha a criação da tabela cursos e os inserts dela aqui...)

-- -----------------------------------------------------
-- 3. No final, criamos apenas a relação (Constraint)
-- -----------------------------------------------------
ALTER TABLE `alunos`
ADD CONSTRAINT `fk_alunos_cursos` -- Nomeando a constraint (Boa prática!)
FOREIGN KEY (`cursopreferido`) REFERENCES `cursos`(`idcurso`);