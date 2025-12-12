CREATE TABLE IF NOT EXISTS items (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL
);

INSERT INTO items (name) VALUES
<<<<<<< HEAD
(''Docker''),
(''Compose''),
(''FastAPI'');
=======
('Docker'),
('Compose'),
('FastAPI');
>>>>>>> 600d60b (TP Docker : API FastAPI + PostgreSQL + Front Nginx)
