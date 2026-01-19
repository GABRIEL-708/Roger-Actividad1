-- Datos de prueba para la base de datos de Seguro de Autos
USE SeguroAutos;

-- Insertar Personas
INSERT INTO Personas (Nombre, Apellido, Cedula, Telefono, Email, Municipio, FechaNacimiento) VALUES
('Juan', 'González', '001-1234567', '9991234567', 'juan@email.com', 'Kanasín', '1990-05-15'),
('María', 'López', '001-1234568', '9991234568', 'maria@email.com', 'Kanasín', '1988-08-22'),
('Carlos', 'Martínez', '001-1234569', '9991234569', 'carlos@email.com', 'Mérida', '1992-03-10'),
('Ana', 'Rodríguez', '001-1234570', '9991234570', 'ana@email.com', 'Kanasín', '1995-11-05'),
('Luis', 'García', '001-1234571', '9991234571', 'luis@email.com', 'Valladolid', '1991-06-20'),
('Paula', 'Hernández', '001-1234572', '9991234572', 'paula@email.com', 'Kanasín', '1993-09-12'),
('Roberto', 'Pérez', '001-1234573', '9991234573', 'roberto@email.com', 'Mérida', '1989-01-30'),
('Sofía', 'Sánchez', '001-1234574', '9991234574', 'sofia@email.com', 'Kanasín', '1994-07-18');

-- Insertar Vehículos
INSERT INTO Vehiculos (PersonaID, Marca, Modelo, Año, Placa, TipoVehiculo, Color) VALUES
(1, 'Honda', 'Civic', 2020, 'YUC001', 'Sedan', 'Blanco'),
(2, 'Toyota', 'Corolla', 2019, 'YUC002', 'Sedan', 'Gris'),
(3, 'Ford', 'Fiesta', 2021, 'YUC003', 'Sedan', 'Azul'),
(4, 'Chevrolet', 'Spark', 2018, 'YUC004', 'Sedan', 'Rojo'),
(5, 'Volkswagen', 'Jetta', 2020, 'YUC005', 'Sedan', 'Negro'),
(6, 'Nissan', 'Versa', 2019, 'YUC006', 'Sedan', 'Blanco'),
(7, 'Hyundai', 'Elantra', 2021, 'YUC007', 'Sedan', 'Plata'),
(8, 'Mazda', 'CX-5', 2022, 'YUC008', 'SUV', 'Negro');

-- Insertar Pólizas
INSERT INTO Polizas (PersonaID, VehiculoID, NumeroPoliza, FechaCompra, FechaVencimiento, Monto, TipoCobertura, Estado) VALUES
(1, 1, 'POL20240001', '2024-01-15', '2025-01-15', 5000.00, 'Cobertura Completa', 'Activa'),
(2, 2, 'POL20240002', '2024-02-20', '2025-02-20', 4500.00, 'Cobertura Completa', 'Activa'),
(3, 3, 'POL20240003', '2024-03-10', '2025-03-10', 5500.00, 'Responsabilidad Civil', 'Activa'),
(4, 4, 'POL20240004', '2024-01-05', '2025-01-05', 4000.00, 'Cobertura Completa', 'Activa'),
(5, 5, 'POL20240005', '2024-04-12', '2025-04-12', 5000.00, 'Cobertura Completa', 'Activa'),
(6, 6, 'POL20240006', '2024-05-18', '2025-05-18', 4800.00, 'Responsabilidad Civil', 'Activa'),
(7, 7, 'POL20240007', '2024-06-22', '2025-06-22', 5200.00, 'Cobertura Completa', 'Activa'),
(8, 8, 'POL20240008', '2024-07-30', '2025-07-30', 6000.00, 'Cobertura Completa', 'Activa');

-- Insertar Accidentes
INSERT INTO Accidentes (PersonaID, VehiculoID, FechaAccidente, HoraAccidente, Municipio, Descripcion, DanosVehiculo) VALUES
(1, 1, '2024-08-15 14:30:00', '14:30:00', 'Kanasín', 'Colisión frontal con otro vehículo', 8000.00),
(2, 2, '2024-09-20 16:45:00', '16:45:00', 'Kanasín', 'Choque en transito', 5000.00),
(3, 3, '2024-10-10 10:15:00', '10:15:00', 'Mérida', 'Accidente en estacionamiento', 3000.00),
(4, 4, '2024-11-05 08:30:00', '08:30:00', 'Kanasín', 'Colisión trasera', 6000.00),
(1, 1, '2024-12-01 18:20:00', '18:20:00', 'Kanasín', 'Choque en intersección', 7000.00),
(6, 6, '2024-12-10 09:00:00', '09:00:00', 'Kanasín', 'Accidente por lluvia', 4500.00),
(2, 2, '2024-12-15 17:00:00', '17:00:00', 'Kanasín', 'Colisión vehicular', 5500.00),
(5, 5, '2024-12-20 15:30:00', '15:30:00', 'Valladolid', 'Choque lateral', 4000.00),
(8, 8, '2024-12-22 19:45:00', '19:45:00', 'Kanasín', 'Accidente en carretera', 9000.00),
(4, 4, '2025-01-05 14:00:00', '14:00:00', 'Kanasín', 'Colisión frontal', 6500.00);

-- Insertar Infracciones
INSERT INTO Infracciones (PersonaID, VehiculoID, FechaInfraccion, TipoInfraccion, Municipio, Monto, Descripcion) VALUES
(1, 1, '2024-08-20', 'Exceso de velocidad', 'Kanasín', 500.00, 'Velocidad excedida en zona urbana'),
(2, 2, '2024-09-25', 'No respetar semáforo', 'Kanasín', 750.00, 'Pasó un semáforo en rojo'),
(3, 3, '2024-10-15', 'Estacionamiento prohibido', 'Mérida', 300.00, 'Estacionado en zona prohibida'),
(4, 4, '2024-11-10', 'Exceso de velocidad', 'Kanasín', 500.00, 'Velocidad excedida'),
(1, 1, '2024-12-05', 'No usar cinturón', 'Kanasín', 400.00, 'Conductor sin cinturón de seguridad'),
(6, 6, '2024-12-12', 'Exceso de velocidad', 'Kanasín', 600.00, 'Velocidad excedida en carretera'),
(2, 2, '2024-12-18', 'Falta de documentos', 'Kanasín', 800.00, 'No portaba documentación del vehículo'),
(5, 5, '2024-12-25', 'Exceso de velocidad', 'Valladolid', 550.00, 'Velocidad excedida'),
(8, 8, '2024-12-28', 'No usar cinturón', 'Kanasín', 400.00, 'Pasajero sin cinturón'),
(4, 4, '2025-01-08', 'Exceso de velocidad', 'Kanasín', 500.00, 'Velocidad excedida en zona escolar');
