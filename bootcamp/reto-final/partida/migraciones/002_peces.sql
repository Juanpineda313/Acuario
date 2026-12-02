CREATE TABLE peces (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(80) NOT NULL,
    especie VARCHAR(80) NOT NULL,
    habitat VARCHAR(60) NOT NULL,
    precio NUMERIC(10,2) NOT NULL
);

INSERT INTO peces (nombre, especie, habitat, precio) VALUES
    ('Azulito', 'Tetra neon', 'Agua dulce', 18.50),
    ('Nube', 'Guppy', 'Agua dulce', 12.00),
    ('Burbujas', 'Betta', 'Agua dulce', 24.90),
    ('Arcoiris', 'Pez arcoiris', 'Agua dulce', 32.50),
    ('Sol', 'Platy', 'Agua dulce', 15.75);