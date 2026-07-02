----Parte 2
---Pregunta 2
--Creacion de llaves
DROP TABLE IF EXISTS reparto_actores;
DROP TABLE IF EXISTS actores;
DROP TABLE IF EXISTS teleseries;

CREATE TABLE actores (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(255) UNIQUE NOT NULL
);

CREATE TABLE teleseries (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(255) UNIQUE NOT NULL
);

CREATE TABLE reparto_actores (
    actor_id INTEGER NOT NULL REFERENCES actores(id),
    teleserie_id INTEGER NOT NULL REFERENCES teleseries(id),
    protagonico BOOLEAN,
    sueldo INTEGER,
    PRIMARY KEY (actor_id, teleserie_id)
);

-- Insertando info

INSERT INTO actores (nombre)
SELECT DISTINCT nombre FROM reparto_soltera_otra_vez
UNION
SELECT DISTINCT nombre FROM reparto_papi_ricky;

INSERT INTO teleseries (nombre) VALUES
('Soltera otra vez'),
('Papi Ricky');

INSERT INTO reparto_actores (actor_id, teleserie_id, protagonico, sueldo)
SELECT a.id, t.id, r.protagonico, r.sueldo
FROM reparto_soltera_otra_vez r
JOIN actores a ON a.nombre = r.nombre
JOIN teleseries t ON t.nombre = 'Soltera otra vez';

INSERT INTO reparto_actores (actor_id, teleserie_id, protagonico, sueldo)
SELECT a.id, t.id, r.protagonico, r.sueldo
FROM reparto_papi_ricky r
JOIN actores a ON a.nombre = r.nombre
JOIN teleseries t ON t.nombre = 'Papi Ricky';

--Pregunta 3
SELECT 
    t.nombre AS teleserie,
    a.nombre AS actor
FROM teleseries t
LEFT JOIN reparto_actores ra ON ra.teleserie_id = t.id AND ra.protagonico = true
LEFT JOIN actores a ON a.id = ra.actor_id
ORDER BY t.nombre, a.nombre;
