-- crear la BD
CREATE DATABASE IF NOT EXISTS taller;
USE taller;

-- taula clients
CREATE TABLE IF NOT EXISTS clients (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    telefon VARCHAR(20),
    correu VARCHAR(100)
);

-- taula vehicles
CREATE TABLE IF NOT EXISTS vehicles (
    id INT AUTO_INCREMENT PRIMARY KEY,
    client_id INT NOT NULL,
    matricula VARCHAR(20) NOT NULL,
    model VARCHAR(50),
    any_fabricacio INT,
    quilometres INT,
    FOREIGN KEY (client_id) REFERENCES clients(id)
);

-- taula cites
CREATE TABLE IF NOT EXISTS cites (
    id INT AUTO_INCREMENT PRIMARY KEY,
    vehicle_id INT NOT NULL,
    data_cita DATE NOT NULL,
    servei_sollicitat VARCHAR(100),
    FOREIGN KEY (vehicle_id) REFERENCES vehicles(id)
);

-- dades prova
INSERT INTO clients (nom, telefon, correu) VALUES
    ('John China', '666345678', 'jchina@gmail.com'),
    ('Osama Bin Laden', '698765432', 'osama.bin@gmail.com'),
    ('Tutankamon', '655111222', 'momiaSeca@gmail.com');

INSERT INTO vehicles (client_id, matricula, model, any_fabricacio, quilometres) VALUES
    (1, '1234ABC', 'Nissan Skyline', 2018, 85000),
    (1, '5678DEF', 'Ford Focus', 2020, 42000),
    (2, '9012GHI', 'Toyota Yaris', 2019, 61000),
    (3, '3456JKL', 'Subaru Impreza', 2017, 112000);

INSERT INTO cites (vehicle_id, data_cita, servei_sollicitat) VALUES
    (1, '2025-05-10', 'Canvi oli'),
    (2, '2025-05-15', 'Revisio frens'),
    (3, '2025-05-20', 'Revisio turbocompresor'),
    (4, '2025-05-22', 'Canvi pneumatics');
