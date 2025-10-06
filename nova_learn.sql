-- NovaLearn SGA - MySQL schema & sample data
DROP DATABASE IF EXISTS nova_learn;
CREATE DATABASE nova_learn CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE nova_learn;

CREATE TABLE alumno (
  id_alumno INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(50) NOT NULL,
  apellido VARCHAR(50) NOT NULL,
  dni VARCHAR(20) UNIQUE NOT NULL,
  email VARCHAR(100) UNIQUE,
  telefono VARCHAR(20)
);

CREATE TABLE docente (
  id_docente INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(50) NOT NULL,
  apellido VARCHAR(50) NOT NULL,
  dni VARCHAR(20) UNIQUE NOT NULL,
  email VARCHAR(100) UNIQUE,
  especialidad VARCHAR(100)
);

CREATE TABLE curso (
  id_curso INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  descripcion TEXT,
  cupo INT NOT NULL,
  id_docente INT,
  FOREIGN KEY (id_docente) REFERENCES docente(id_docente)
    ON UPDATE CASCADE ON DELETE SET NULL
);

CREATE TABLE inscripcion (
  id_inscripcion INT AUTO_INCREMENT PRIMARY KEY,
  id_alumno INT NOT NULL,
  id_curso INT NOT NULL,
  fecha_inscripcion DATE NOT NULL,
  UNIQUE KEY uniq_alumno_curso (id_alumno, id_curso),
  FOREIGN KEY (id_alumno) REFERENCES alumno(id_alumno)
    ON UPDATE CASCADE ON DELETE CASCADE,
  FOREIGN KEY (id_curso) REFERENCES curso(id_curso)
    ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE calificacion (
  id_calificacion INT AUTO_INCREMENT PRIMARY KEY,
  id_inscripcion INT UNIQUE NOT NULL,
  nota_final DECIMAL(4,2) CHECK (nota_final BETWEEN 0 AND 10),
  FOREIGN KEY (id_inscripcion) REFERENCES inscripcion(id_inscripcion)
    ON UPDATE CASCADE ON DELETE CASCADE
);

-- Datos de ejemplo
INSERT INTO alumno(nombre, apellido, dni, email, telefono) VALUES
('Juan','Pérez','12345678','juan.perez@novalearn.edu','1122334455'),
('María','Gómez','22334455','maria.gomez@novalearn.edu','1144556677'),
('Luis','Rodríguez','33445566','luis.rod@novalearn.edu','1177889900');

INSERT INTO docente(nombre, apellido, dni, email, especialidad) VALUES
('Ana','López','44556677','ana.lopez@novalearn.edu','Programación Java'),
('Carlos','Suárez','55667788','carlos.suarez@novalearn.edu','Bases de Datos');

INSERT INTO curso(nombre, descripcion, cupo, id_docente) VALUES
('Programación I','Introducción a Java y POO',30,1),
('Base de Datos I','Modelo relacional y SQL',25,2);

INSERT INTO inscripcion(id_alumno, id_curso, fecha_inscripcion) VALUES
(1,1,'2025-03-10'),
(2,1,'2025-03-11'),
(3,2,'2025-03-12');

INSERT INTO calificacion(id_inscripcion, nota_final) VALUES
(1,8.50),
(2,9.00),
(3,7.75);

-- Consultas útiles
-- 1) Alumnos por curso
SELECT c.nombre AS curso, a.apellido, a.nombre
FROM inscripcion i
JOIN alumno a ON a.id_alumno = i.id_alumno
JOIN curso c  ON c.id_curso  = i.id_curso
ORDER BY c.nombre, a.apellido;

-- 2) Promedio de notas por curso
SELECT c.nombre AS curso, ROUND(AVG(nota_final),2) AS promedio
FROM inscripcion i
JOIN curso c ON c.id_curso = i.id_curso
JOIN calificacion cal ON cal.id_inscripcion = i.id_inscripcion
GROUP BY c.nombre;

-- 3) Cupos disponibles (cupos - inscripciones)
SELECT c.nombre AS curso, (c.cupo - COUNT(i.id_inscripcion)) AS cupos_disponibles
FROM curso c
LEFT JOIN inscripcion i ON i.id_curso = c.id_curso
GROUP BY c.id_curso, c.nombre, c.cupo;