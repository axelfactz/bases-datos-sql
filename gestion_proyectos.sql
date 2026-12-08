-- Creación de base de datos relacional para gestión de equipos y proyectos
CREATE DATABASE IF NOT EXISTS gestion_proyectos;
USE gestion_proyectos;

-- Tabla de Departamentos
CREATE TABLE departamentos (
    id_departamento INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    ubicacion VARCHAR(50)
);

-- Tabla de Desarrolladores
CREATE TABLE desarrolladores (
    id_desarrollador INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    especialidad VARCHAR(50),
    fecha_alta DATE,
    id_departamento INT,
    FOREIGN KEY (id_departamento) REFERENCES departamentos(id_departamento)
);

-- Tabla de Proyectos
CREATE TABLE proyectos (
    id_proyecto INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(100) NOT NULL,
    estado ENUM('Planificado', 'En curso', 'Finalizado') DEFAULT 'Planificado',
    id_responsable INT,
    FOREIGN KEY (id_responsable) REFERENCES desarrolladores(id_desarrollador)
);

-- Inserción de datos de prueba
INSERT INTO departamentos (nombre, ubicacion) VALUES
('Desarrollo Backend', 'Barcelona'),
('Desarrollo Multiplataforma', 'Remoto'),
('Infraestructura y Datos', 'Terrassa');

INSERT INTO desarrolladores (nombre, especialidad, fecha_alta, id_departamento) VALUES
('Axel Barberà', 'Java / SQL', '2026-09-01', 1),
('Laura Gómez', 'Android / Kotlin', '2026-05-15', 2),
('Marc Soler', 'Bases de Datos', '2025-11-10', 3);

INSERT INTO proyectos (titulo, estado, id_responsable) VALUES
('API Gestión Residencial', 'En curso', 1),
('App Seguimiento Educativo', 'Planificado', 2),
('Migración BD Clientes', 'Finalizado', 3);

-- CONSULTAS DE PRÁCTICA (SELECT, JOIN, GROUP BY)

-- 1. Listar todos los desarrolladores junto con su departamento
SELECT d.nombre AS Desarrollador, d.especialidad, dep.nombre AS Departamento, dep.ubicacion
FROM desarrolladores d
INNER JOIN departamentos dep ON d.id_departamento = dep.id_departamento;

-- 2. Consultar proyectos activos ('En curso') y el nombre de su responsable
SELECT p.titulo AS Proyecto, p.estado, d.nombre AS Responsable
FROM proyectos p
INNER JOIN desarrolladores d ON p.id_responsable = d.id_desarrollador
WHERE p.estado = 'En curso';

-- 3. Contar cuántos desarrolladores hay por cada departamento
SELECT dep.nombre AS Departamento, COUNT(d.id_desarrollador) AS Total_Desarrolladores
FROM departamentos dep
LEFT JOIN desarrolladores d ON dep.id_departamento = d.id_departamento
GROUP BY dep.nombre;