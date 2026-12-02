-- Datos del catalogo. Puede ejecutarse de nuevo sin repetir los clubes.
BEGIN;

-- Mantener una sola carga del catalogo a la vez.
SELECT pg_advisory_xact_lock(20261202);

CREATE TEMP TABLE catalogo_inicial (
    nombre VARCHAR(100) PRIMARY KEY,
    descripcion TEXT,
    horario VARCHAR(150),
    lugar VARCHAR(150),
    contacto VARCHAR(150)
) ON COMMIT DROP;

-- Recuperados del Laboratorio 2 de Marta, paginas 11 y 12.
INSERT INTO catalogo_inicial VALUES
    ('Club de Basketball',
     'Club de basketball, contamos con equipo masculino y femenino.',
     'Martes y Jueves - 2:00 p.m',
     'Gimnasio',
     'cu_basket@edu.pa'),
    ('Club de Lectura',
     'En este club acordamos lecturas mensuales y nos reunimos para discutirlas y realizar dinamicas.',
     'Miercoles - 4:00 p.m',
     'Salon audiovisual #3',
     'cu_lectura@edu.pa'),
    ('Club de Tenis',
     'Estamos activamente buscando miembros con o sin experiencia para formar un equipo competitivo.',
     'Lunes y Miercoles - 3:00 p.m',
     'Cancha multiusos',
     'cu_tenis@edu.pa');

-- Datos ficticios nuevos para completar los clubes que agregamos en las pruebas.
-- No proceden del archivo original de Marta.
INSERT INTO catalogo_inicial VALUES
    ('Club de Ajedrez',
     'Practica ajedrez, aprende estrategias y participa en partidas con otros estudiantes.',
     'Sabados - 10:00 a.m',
     'Aula B-101',
     'ajedrez@example.invalid'),
    ('Club de Teatro',
     'Participa en ejercicios de actuacion, expresion escenica y montajes estudiantiles.',
     'Viernes - 2:00 p.m',
     'Auditorio universitario',
     'teatro@example.invalid');

-- Completar los clubes existentes conservando sus IDs y sus inscripciones.
UPDATE clubes AS c
SET descripcion = datos.descripcion,
    horario = datos.horario,
    lugar = datos.lugar,
    contacto = datos.contacto
FROM catalogo_inicial AS datos
WHERE c.nombre = datos.nombre;

-- Agregar solamente los clubes que todavia no existen.
INSERT INTO clubes (nombre, descripcion, horario, lugar, contacto)
SELECT datos.nombre, datos.descripcion, datos.horario, datos.lugar, datos.contacto
FROM catalogo_inicial AS datos
WHERE NOT EXISTS (
    SELECT 1 FROM clubes AS c WHERE c.nombre = datos.nombre
);

COMMIT;
