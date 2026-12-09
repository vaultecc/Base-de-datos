-- Configuración inicial y creación de la base de datos
DROP DATABASE IF EXISTS musica_db;
CREATE DATABASE musica_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE musica_db;

-- 1. Creación de la tabla de músicos / grupos
CREATE TABLE cantantes (
    idmusico INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    pais VARCHAR(50) NOT NULL,
    genero VARCHAR(50) NOT NULL,
    anio_formacion YEAR NOT NULL
) ENGINE=InnoDB;

-- 2. Creación de la tabla de discos (relacionada con musicos)
CREATE TABLE discos (
    iddisco INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    anio_lanzamiento YEAR NOT NULL,
    discografica VARCHAR(100),
    musico_id INT NOT NULL,
    CONSTRAINT fk_musico_disco 
        FOREIGN KEY (musico_id) REFERENCES cantantes(idmusico) 
        ON DELETE CASCADE 
        ON UPDATE CASCADE
) ENGINE=InnoDB;

-- 3. Inserción de 10 músicos o grupos
-- Nota: Los IDs del 8 al 10 no tendrán discos asignados para probar consultas LEFT JOIN
INSERT INTO musicos (id, nombre, pais, genero, anio_formacion) VALUES
(1, 'Soda Stereo', 'Argentina', 'Rock en español', 1982),
(2, 'Pink Floyd', 'Reino Unido', 'Rock progresivo', 1965),
(3, 'Daft Punk', 'Francia', 'Electrónica', 1993),
(4, 'Radiohead', 'Reino Unido', 'Rock alternativo', 1985),
(5, 'Rosalía', 'España', 'Pop experimental / Flamenco', 2013),
(6, 'Metallica', 'Estados Unidos', 'Heavy Metal', 1981),
(7, 'Héroes del Silencio', 'España', 'Rock', 1984),
(8, 'Los Bunkers', 'Chile', 'Rock alternativo', 1999),         -- Sin discos en la BD
(9, 'Björk', 'Islandia', 'Art Pop / Electrónica', 1977),       -- Sin discos en la BD
(10, 'Café Tacvba', 'México', 'Rock alternativo', 1989);       -- Sin discos en la BD

-- 4. Inserción de 18 discos (varios pertenecen al mismo músico)
INSERT INTO discos (titulo, anio_lanzamiento, discografica, musico_id) VALUES
-- Discos de Soda Stereo (3)
('Signos', 1986, 'CBS', 1),
('Canción Animal', 1990, 'CBS', 1),
('Sueño Stereo', 1995, 'BMG', 1),

-- Discos de Pink Floyd (3)
('The Dark Side of the Moon', 1973, 'Harvest', 2),
('Wish You Were Here', 1975, 'Harvest', 2),
('The Wall', 1979, 'Harvest', 2),

-- Discos de Daft Punk (3)
('Homework', 1997, 'Virgin', 3),
('Discovery', 2001, 'Virgin', 3),
('Random Access Memories', 2013, 'Columbia', 3),

-- Discos de Radiohead (3)
('OK Computer', 1997, 'Parlophone', 4),
('Kid A', 2000, 'Parlophone', 4),
('In Rainbows', 2007, 'XL Recordings', 4),

-- Discos de Rosalía (2)
('El Mal Querer', 2018, 'Sony Music', 5),
('Motomami', 2022, 'Columbia', 5),

-- Discos de Metallica (2)
('Master of Puppets', 1986, 'Elektra', 6),
('Metallica (The Black Album)', 1991, 'Elektra', 6),

-- Discos de Héroes del Silencio (2)
('Senderos de traición', 1990, 'EMI', 7),
('Avalancha', 1995, 'EMI', 7);