-- CONSULTA 1: Análisis completo de accidentes, infracciones y personas de riesgo
-- Esta consulta muestra:
-- 1. Número total de accidentes
-- 2. Número total de infracciones
-- 3. Horas donde surgen más accidentes
-- 4. Municipios con más frecuencias de accidentes (especialmente Kanasín)
-- 5. Personas con mayor índice de accidentes
-- 6. Personas con menor índice de accidentes

USE SeguroAutos;

-- SUBCONULTA 1: Resumen de accidentes e infracciones
SELECT 
    (SELECT COUNT(*) FROM Accidentes) AS 'Total de Accidentes',
    (SELECT COUNT(*) FROM Infracciones) AS 'Total de Infracciones',
    (SELECT COUNT(DISTINCT PersonaID) FROM Accidentes) AS 'Personas con Accidentes',
    (SELECT COUNT(DISTINCT PersonaID) FROM Infracciones) AS 'Personas con Infracciones';

-- SUBCONULTA 2: Horas donde surgen más accidentes
SELECT 
    HOUR(HoraAccidente) AS 'Hora del Día',
    COUNT(*) AS 'Cantidad de Accidentes',
    CONCAT(HOUR(HoraAccidente), ':00 - ', HOUR(HoraAccidente), ':59') AS 'Rango Horario'
FROM Accidentes
GROUP BY HOUR(HoraAccidente)
ORDER BY COUNT(*) DESC;

-- SUBCONULTA 3: Municipios con más frecuencias de accidentes
SELECT 
    Municipio,
    COUNT(*) AS 'Cantidad de Accidentes',
    COUNT(DISTINCT PersonaID) AS 'Personas Involucradas',
    ROUND(AVG(DanosVehiculo), 2) AS 'Daño Promedio'
FROM Accidentes
GROUP BY Municipio
ORDER BY COUNT(*) DESC;

-- SUBCONULTA 4: Personas con mayor índice de accidentes (Top 5)
SELECT 
    CONCAT(p.Nombre, ' ', p.Apellido) AS 'Nombre de la Persona',
    p.Cedula AS 'Cédula',
    p.Municipio,
    COUNT(DISTINCT a.AccidenteID) AS 'Cantidad de Accidentes',
    COUNT(DISTINCT i.InfraccionID) AS 'Cantidad de Infracciones',
    ROUND(SUM(a.DanosVehiculo), 2) AS 'Daño Total en Accidentes',
    ROUND(SUM(i.Monto), 2) AS 'Multas Totales'
FROM Personas p
LEFT JOIN Accidentes a ON p.PersonaID = a.PersonaID
LEFT JOIN Infracciones i ON p.PersonaID = i.PersonaID
GROUP BY p.PersonaID, p.Nombre, p.Apellido, p.Cedula, p.Municipio
HAVING COUNT(DISTINCT a.AccidenteID) > 0
ORDER BY COUNT(DISTINCT a.AccidenteID) DESC
LIMIT 5;

-- SUBCONULTA 5: Personas con menor índice de accidentes (que tengan pólizas)
SELECT 
    CONCAT(p.Nombre, ' ', p.Apellido) AS 'Nombre de la Persona',
    p.Cedula AS 'Cédula',
    p.Municipio,
    COUNT(DISTINCT a.AccidenteID) AS 'Cantidad de Accidentes',
    COUNT(DISTINCT i.InfraccionID) AS 'Cantidad de Infracciones'
FROM Personas p
LEFT JOIN Accidentes a ON p.PersonaID = a.PersonaID
LEFT JOIN Infracciones i ON p.PersonaID = i.PersonaID
WHERE p.PersonaID IN (SELECT PersonaID FROM Polizas)
GROUP BY p.PersonaID, p.Nombre, p.Apellido, p.Cedula, p.Municipio
ORDER BY COUNT(DISTINCT a.AccidenteID) ASC, COUNT(DISTINCT i.InfraccionID) ASC
LIMIT 5;
