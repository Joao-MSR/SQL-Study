USE curso;

DROP TABLE IF EXISTS funcionario;
DROP TABLE IF EXISTS departamento;
DROP TABLE IF EXISTS cargo;

-- CREATE
CREATE TABLE departamento (
  id_departamento INT AUTO_INCREMENT PRIMARY KEY,
  nome_departamento VARCHAR(15)
) AUTO_INCREMENT = 100;

CREATE TABLE cargo (
  id_cargo INT AUTO_INCREMENT PRIMARY KEY,
  nome_cargo VARCHAR(15),
  min_sal DECIMAL(10,2),
  max_sal DECIMAL(10,2)
) AUTO_INCREMENT = 300;

CREATE TABLE funcionario (
  id_funcionario INT AUTO_INCREMENT PRIMARY KEY,
  nome_funcionario VARCHAR(40),
  salario DECIMAL(10,2),
  id_departamento INT,
  id_cargo INT,
  CONSTRAINT fk_id_cargo FOREIGN KEY (id_cargo) REFERENCES cargo(id_cargo),
  CONSTRAINT fk_id_departamento FOREIGN KEY (id_departamento) REFERENCES departamento(id_departamento)
);

-- INSERT
INSERT INTO departamento (nome_departamento) VALUES ('Vendas');
INSERT INTO departamento (nome_departamento) VALUES ('Contabilidade');

INSERT INTO cargo (nome_cargo, min_sal, max_sal) VALUES ('Vendedor', 1000, 5000);
INSERT INTO cargo (nome_cargo, min_sal, max_sal) VALUES ('Contador', 1000, 5000);

INSERT INTO funcionario (nome_funcionario, salario, id_departamento, id_cargo) VALUES ('Pedro', 2000, 100, 300);
INSERT INTO funcionario (nome_funcionario, salario, id_departamento, id_cargo) VALUES ('Ana', 3000, 100, 300);
INSERT INTO funcionario (nome_funcionario, salario, id_departamento, id_cargo) VALUES ('Marta', 5000, 101, 301);
INSERT INTO funcionario (nome_funcionario, salario, id_departamento, id_cargo) VALUES ('Maria', 4000, 101, 301);