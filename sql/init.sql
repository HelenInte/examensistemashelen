CREATE TABLE avisos(
	id INT AUTO_INCREMENT PRIMARY KEY,
	texto VARCHAR(100)
);
INSERT INTO avisos (texto) VALUES ('¡Hola! La base de datos sse configuro sola');
INSERT INTO avisos (texto) VALUES ('El Nivel 1 esta funcionando perfectamente');

CREATE TABLE IF NOT EXISTS usuarios (
	id INT AUTO_INCREMENT PRIMARY KEY,
	nombre VARCHAR(50) NOT NULL,
	email VARCHAR(100)
);
INSERT IGNORE INTO usuarios (nombre, email) VALUES ('helen', 'helen@lab.com');
