-- CONSULTA 2: Información de Pólizas y Atributos de Vehículos
-- Esta consulta muestra:
-- 1. Nombre de la persona
-- 2. Cantidad/Número de la póliza
-- 3. Fecha de compra de la póliza
-- 4. Atributos del vehículo

USE SeguroAutos;

SELECT 
    CONCAT(p.Nombre, ' ', p.Apellido) AS 'Nombre de la Persona',
    p.Cedula AS 'Cédula',
    p.Telefono AS 'Teléfono',
    p.Email AS 'Email',
    p.Municipio AS 'Municipio',
    
    -- Información de la Póliza
    pol.NumeroPoliza AS 'Número de Póliza',
    pol.FechaCompra AS 'Fecha de Compra de Póliza',
    pol.FechaVencimiento AS 'Fecha de Vencimiento',
    pol.Monto AS 'Monto de Cobertura',
    pol.TipoCobertura AS 'Tipo de Cobertura',
    pol.Estado AS 'Estado de Póliza',
    
    -- Atributos del Vehículo
    v.Marca AS 'Marca del Vehículo',
    v.Modelo AS 'Modelo del Vehículo',
    v.Año AS 'Año del Vehículo',
    v.Placa AS 'Placa del Vehículo',
    v.TipoVehiculo AS 'Tipo de Vehículo',
    v.Color AS 'Color del Vehículo',
    
    -- Información adicional de riesgo
    COALESCE(COUNT(DISTINCT a.AccidenteID), 0) AS 'Accidentes Registrados',
    COALESCE(COUNT(DISTINCT i.InfraccionID), 0) AS 'Infracciones Registradas'
    
FROM Personas p
INNER JOIN Polizas pol ON p.PersonaID = pol.PersonaID
INNER JOIN Vehiculos v ON pol.VehiculoID = v.VehiculoID
LEFT JOIN Accidentes a ON p.PersonaID = a.PersonaID
LEFT JOIN Infracciones i ON p.PersonaID = i.PersonaID

GROUP BY 
    p.PersonaID,
    p.Nombre,
    p.Apellido,
    p.Cedula,
    p.Telefono,
    p.Email,
    p.Municipio,
    pol.PolizaID,
    pol.NumeroPoliza,
    pol.FechaCompra,
    pol.FechaVencimiento,
    pol.Monto,
    pol.TipoCobertura,
    pol.Estado,
    v.VehiculoID,
    v.Marca,
    v.Modelo,
    v.Año,
    v.Placa,
    v.TipoVehiculo,
    v.Color
ORDER BY p.Nombre, p.Apellido;
