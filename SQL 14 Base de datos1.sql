CREATE DATABASE IF NOT EXISTS recetas_cocina_3fn;
USE recetas_cocina_3fn;

CREATE TABLE Miembros (
    id_Miembro VARCHAR(30) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    correo_electronico VARCHAR(120) NOT NULL UNIQUE,
    tipo_perfil VARCHAR(50) NOT NULL,
    fecha_registro DATE NOT NULL
);

CREATE TABLE Recetas (
    id_codigo_receta VARCHAR(30) PRIMARY KEY,
    id_Miembro VARCHAR(30) NOT NULL,
    titulo VARCHAR(120) NOT NULL,
    descripcion VARCHAR(180),
    tiempo_preparacion INT NOT NULL,
    porciones INT NOT NULL,
    dificultad VARCHAR(40) NOT NULL,
    CONSTRAINT fk_receta_miembro
        FOREIGN KEY (id_Miembro) REFERENCES Miembros(id_Miembro)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Pasos (
    id_paso VARCHAR(30) PRIMARY KEY,
    id_codigo_receta VARCHAR(30) NOT NULL,
    numero_paso INT NOT NULL,
    descripcion_detallada VARCHAR(200) NOT NULL,
    imagen VARCHAR(120),
    tiempo_estimado INT NOT NULL,
    CONSTRAINT fk_paso_receta
        FOREIGN KEY (id_codigo_receta) REFERENCES Recetas(id_codigo_receta)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE Ingredientes (
    id_codigo_ingrediente VARCHAR(30) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    unidad_medida VARCHAR(30) NOT NULL,
    descripcion VARCHAR(150),
    categoria VARCHAR(60)
);

CREATE TABLE Receta_Ingredientes (
    id_codigo_receta VARCHAR(30) NOT NULL,
    id_codigo_ingrediente VARCHAR(30) NOT NULL,
    cantidad DECIMAL(10, 2) NOT NULL,
    PRIMARY KEY (id_codigo_receta, id_codigo_ingrediente),
    CONSTRAINT fk_rec_ing_receta
        FOREIGN KEY (id_codigo_receta) REFERENCES Recetas(id_codigo_receta)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_rec_ing_ingrediente
        FOREIGN KEY (id_codigo_ingrediente) REFERENCES Ingredientes(id_codigo_ingrediente)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Resenas (
    id_Miembro VARCHAR(30) NOT NULL,
    id_codigo_receta VARCHAR(30) NOT NULL,
    puntuacion INT NOT NULL,
    comentario VARCHAR(220),
    fecha_publicacion DATE NOT NULL,
    PRIMARY KEY (id_Miembro, id_codigo_receta),
    CONSTRAINT fk_resena_miembro
        FOREIGN KEY (id_Miembro) REFERENCES Miembros(id_Miembro)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_resena_receta
        FOREIGN KEY (id_codigo_receta) REFERENCES Recetas(id_codigo_receta)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

INSERT INTO Miembros (id_Miembro, nombre, correo_electronico, tipo_perfil, fecha_registro) VALUES
    ('MEM-01', 'Lucia Gomez', 'lucia@cocina.com', 'Chef', '2026-03-12'),
    ('MEM-02', 'Tomas Vera', 'tomas@cocina.com', 'Aficionado', '2026-04-25');

INSERT INTO Recetas (id_codigo_receta, id_Miembro, titulo, descripcion, tiempo_preparacion, porciones, dificultad) VALUES
    ('REC-10', 'MEM-01', 'Empanadas Mendocinas', 'Masa criolla y relleno', 60, 4, 'Media'),
    ('REC-20', 'MEM-02', 'Pasta al Pomodoro', 'Salsa rapida de tomate', 25, 2, 'Baja');

INSERT INTO Pasos (id_paso, id_codigo_receta, numero_paso, descripcion_detallada, imagen, tiempo_estimado) VALUES
    ('PAS-1', 'REC-10', 1, 'Cortar fino y dorar', 'img/p1.jpg', 15),
    ('PAS-2', 'REC-10', 2, 'Cerrar repulgue', 'img/p2.jpg', 20),
    ('PAS-10', 'REC-20', 1, 'Hervir con sal', 'img/p10.jpg', 10);

INSERT INTO Ingredientes (id_codigo_ingrediente, nombre, unidad_medida, descripcion, categoria) VALUES
    ('ING-1', 'Carne picada', 'kg', 'Corte magro', 'Carnes'),
    ('ING-2', 'Cebolla', 'kg', 'Blanca comun', 'Verduras'),
    ('ING-5', 'Tomate triturado', 'g', 'Natural', 'Conservas');

INSERT INTO Receta_Ingredientes (id_codigo_receta, id_codigo_ingrediente, cantidad) VALUES
    ('REC-10', 'ING-1', 1.00),
    ('REC-10', 'ING-2', 0.50),
    ('REC-20', 'ING-5', 400.00);

INSERT INTO Resenas (id_Miembro, id_codigo_receta, puntuacion, comentario, fecha_publicacion) VALUES
    ('MEM-02', 'REC-10', 5, 'Quedaron espectaculares', '2026-12-02'),
    ('MEM-01', 'REC-20', 4, 'Muy practica', '2026-12-02');

SELECT * FROM Recetas;

SELECT
    id_codigo_receta AS receta,
    titulo,
    tiempo_preparacion AS minutos,
    dificultad
FROM Recetas;

SELECT DISTINCT categoria
FROM Ingredientes;

SELECT id_codigo_receta, titulo, tiempo_preparacion, porciones, dificultad
FROM Recetas
WHERE tiempo_preparacion <= 60 AND porciones >= 2;

SELECT id_Miembro, nombre, correo_electronico, tipo_perfil
FROM Miembros
WHERE correo_electronico LIKE '%@cocina.com';

SELECT id_Miembro, id_codigo_receta, puntuacion, comentario
FROM Resenas
WHERE comentario IS NOT NULL;

SELECT id_codigo_receta, titulo, tiempo_preparacion
FROM Recetas
ORDER BY tiempo_preparacion ASC, titulo ASC;

SELECT id_Miembro, id_codigo_receta, puntuacion, fecha_publicacion
FROM Resenas
ORDER BY puntuacion DESC, fecha_publicacion DESC;

UPDATE Recetas
SET porciones = 6
WHERE id_codigo_receta = 'REC-10';

UPDATE Resenas
SET puntuacion = 5
WHERE id_Miembro = 'MEM-01' AND id_codigo_receta = 'REC-20';

DELETE FROM Resenas
WHERE id_Miembro = 'MEM-01' AND id_codigo_receta = 'REC-20';