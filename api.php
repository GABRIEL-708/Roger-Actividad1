<?php
/**
 * API Backend para Seguro de Autos
 * Conecta el HTML con la base de datos MySQL
 */

header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *');

// ==================== CONFIGURACIÓN ====================

// Para MySQL
$servername = "localhost";
$username = "root";
$password = "";  // Vacío por defecto en XAMPP
$database = "seguroautos";
$port = 3306;

// Para SQL Server (descomenta si lo usas)
/*
$servername = "localhost";
$database = "SeguroAutos";
$username = "sa";
$password = "TuContraseña";
$driver = "sqlsrv";
$port = 1433;
*/

// ==================== CONEXIÓN ====================

try {
    // Conexión MySQL
    $conn = new mysqli($servername, $username, $password, $database, $port);
    
    // Verificar conexión
    if ($conn->connect_error) {
        throw new Exception("Error de conexión: " . $conn->connect_error);
    }
    
    // Configurar charset
    $conn->set_charset("utf8mb4");
    
} catch (Exception $e) {
    echo json_encode([
        'success' => false,
        'message' => $e->getMessage()
    ]);
    exit;
}

// ==================== FUNCIONES ====================

function ejecutarConsulta($sql) {
    global $conn;
    $resultado = $conn->query($sql);
    
    if (!$resultado) {
        throw new Exception("Error en consulta: " . $conn->error);
    }
    
    $datos = [];
    while ($row = $resultado->fetch_assoc()) {
        $datos[] = $row;
    }
    
    return $datos;
}

// ==================== PROCESAMIENTO DE ACCIONES ====================

$action = isset($_POST['action']) ? $_POST['action'] : '';

try {
    switch ($action) {
        
        // CONSULTA 1: Resumen general
        case 'consulta1':
            $sql = "SELECT 
                (SELECT COUNT(*) FROM Accidentes) AS 'Total de Accidentes',
                (SELECT COUNT(*) FROM Infracciones) AS 'Total de Infracciones',
                (SELECT COUNT(DISTINCT PersonaID) FROM Accidentes) AS 'Personas con Accidentes',
                (SELECT COUNT(DISTINCT PersonaID) FROM Infracciones) AS 'Personas con Infracciones'";
            
            $datos = ejecutarConsulta($sql);
            echo json_encode([
                'success' => true,
                'resumen' => $datos
            ]);
            break;
        
        // Horas de mayor accidentalidad
        case 'horas':
            $sql = "SELECT 
                HOUR(HoraAccidente) AS 'Hora del Día',
                COUNT(*) AS 'Cantidad de Accidentes',
                CONCAT(HOUR(HoraAccidente), ':00 - ', HOUR(HoraAccidente), ':59') AS 'Rango Horario'
            FROM Accidentes
            GROUP BY HOUR(HoraAccidente)
            ORDER BY COUNT(*) DESC";
            
            $datos = ejecutarConsulta($sql);
            echo json_encode([
                'success' => true,
                'data' => $datos
            ]);
            break;
        
        // Municipios con mayor accidentalidad
        case 'municipios':
            $sql = "SELECT 
                Municipio,
                COUNT(*) AS 'Cantidad de Accidentes',
                COUNT(DISTINCT PersonaID) AS 'Personas Involucradas',
                ROUND(AVG(DanosVehiculo), 2) AS 'Daño Promedio'
            FROM Accidentes
            GROUP BY Municipio
            ORDER BY COUNT(*) DESC";
            
            $datos = ejecutarConsulta($sql);
            echo json_encode([
                'success' => true,
                'data' => $datos
            ]);
            break;
        
        // Personas con mayor índice de accidentes
        case 'alto_riesgo':
            $sql = "SELECT 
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
            LIMIT 5";
            
            $datos = ejecutarConsulta($sql);
            echo json_encode([
                'success' => true,
                'data' => $datos
            ]);
            break;
        
        // Personas con menor índice de accidentes
        case 'bajo_riesgo':
            $sql = "SELECT 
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
            LIMIT 5";
            
            $datos = ejecutarConsulta($sql);
            echo json_encode([
                'success' => true,
                'data' => $datos
            ]);
            break;
        
        // CONSULTA 2: Pólizas y vehículos
        case 'consulta2':
            $sql = "SELECT 
                CONCAT(p.Nombre, ' ', p.Apellido) AS 'Nombre de la Persona',
                p.Cedula AS 'Cédula',
                p.Telefono AS 'Teléfono',
                p.Email AS 'Email',
                p.Municipio AS 'Municipio',
                pol.NumeroPoliza AS 'Número de Póliza',
                pol.FechaCompra AS 'Fecha de Compra de Póliza',
                pol.FechaVencimiento AS 'Fecha de Vencimiento',
                pol.Monto AS 'Monto de Cobertura',
                pol.TipoCobertura AS 'Tipo de Cobertura',
                pol.Estado AS 'Estado de Póliza',
                v.Marca AS 'Marca del Vehículo',
                v.Modelo AS 'Modelo del Vehículo',
                v.Año AS 'Año del Vehículo',
                v.Placa AS 'Placa del Vehículo',
                v.TipoVehiculo AS 'Tipo de Vehículo',
                v.Color AS 'Color del Vehículo',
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
            ORDER BY p.Nombre, p.Apellido";
            
            $datos = ejecutarConsulta($sql);
            echo json_encode([
                'success' => true,
                'data' => $datos
            ]);
            break;
        
        default:
            echo json_encode([
                'success' => false,
                'message' => 'Acción no válida'
            ]);
            break;
    }
    
} catch (Exception $e) {
    echo json_encode([
        'success' => false,
        'message' => $e->getMessage()
    ]);
} finally {
    $conn->close();
}
?>
