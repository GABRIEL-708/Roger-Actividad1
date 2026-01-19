# 🚗 GUÍA RÁPIDA DE INSTALACIÓN - Seguro de Autos

## ✅ Lo que tienes:
- ✅ Base de datos SQL completa
- ✅ Datos de prueba
- ✅ Consultas SQL
- ✅ **Interfaz HTML moderna y responsiva**
- ✅ **Backend PHP para conectar todo**

---

## 🎯 OPCIÓN RECOMENDADA: MySQL + XAMPP

### Paso 1️⃣: Descargar e Instalar XAMPP
1. Descarga: https://www.apachefriends.org/
2. Instala seleccionando: **Apache + MySQL + PHP**
3. Completa la instalación

### Paso 2️⃣: Crear la Base de Datos
1. Inicia XAMPP (panel de control)
2. Haz clic en **"Start"** en Apache y MySQL
3. Abre phpMyAdmin: http://localhost/phpmyadmin
4. Ejecuta los archivos SQL en este orden:
   - `01_crear_base_datos.sql` (crear estructura)
   - `02_datos_prueba.sql` (insertar datos)

### Paso 3️⃣: Copiar Archivos a XAMPP
1. Carpeta XAMPP está en: `C:\xampp\htdocs\`
2. Crea una carpeta: `C:\xampp\htdocs\seguro_autos\`
3. Copia estos archivos a esa carpeta:
   - `consultas.html`
   - `api.php`

### Paso 4️⃣: Verificar Conexión en api.php
Si necesitas cambiar credenciales, edita `api.php`:
```php
$servername = "localhost";
$username = "root";
$password = "";  // Vacío en XAMPP por defecto
$database = "SeguroAutos";
$port = 3306;
```

### Paso 5️⃣: ¡Usar la Interfaz!
Abre en tu navegador:
```
http://localhost/seguro_autos/consultas.html
```

---

## 🔵 OPCIÓN ALTERNATIVA: SQL Server

Si prefieres SQL Server (más complejo):

### En api.php, cambia:
```php
// PARA SQL SERVER - descomenta esto:
$servername = "localhost";
$database = "SeguroAutos";
$username = "sa";
$password = "TuContraseña";

// Usa PDO con driver sqlsrv
$dsn = "sqlsrv:Server=$servername;Database=$database";
try {
    $conn = new PDO($dsn, $username, $password);
} catch (PDOException $e) {
    die(json_encode(['success' => false, 'message' => $e->getMessage()]));
}
```

### Para crear BD en SQL Server:
1. Abre SQL Server Management Studio
2. Ejecuta: `01_crear_base_datos.sql` (ajusta sintaxis si es necesario)
3. Ejecuta: `02_datos_prueba.sql`

---

## 🐛 Solucionar Problemas

### ❌ "Error de conexión: Can't connect to MySQL"
- Asegúrate que MySQL esté corriendo en XAMPP
- Verifica que el puerto sea 3306
- Comprueba usuario/contraseña en phpMyAdmin

### ❌ "Tabla no existe"
- Verifica que ejecutaste `01_crear_base_datos.sql`
- Verifica que ejecutaste `02_datos_prueba.sql`
- Revisa que la base de datos se llamé **SeguroAutos**

### ❌ "Error 404 en api.php"
- Verifica que `api.php` esté en: `C:\xampp\htdocs\seguro_autos\`
- Revisa la URL en el navegador

### ❌ "La interfaz se ve pero no carga datos"
- Abre la consola del navegador (F12)
- Busca errores en la pestaña "Console"
- Verifica que MySQL esté activo
- Comprueba la ruta de conexión en `api.php`

---

## 📊 Qué hace cada consulta

### Consulta 1: Análisis de Accidentes
- Resumen total de accidentes
- Horas de mayor accidentalidad
- Municipios con más accidentes (incluyendo Kanasín)
- Personas de alto riesgo (con más accidentes)
- Personas de bajo riesgo (con menos accidentes)

### Consulta 2: Pólizas y Vehículos
- Información completa de personas aseguradas
- Número y fecha de pólizas
- Detalles del vehículo (marca, modelo, año, placa, tipo, color)
- Historial de accidentes e infracciones por persona

---

## 💡 Consejos

✅ Siempre inicia Apache y MySQL antes de usar  
✅ Usa Firefox o Chrome para mejor compatibilidad  
✅ Los datos de prueba incluyen varios accidentes en Kanasín  
✅ Puedes agregar más datos directamente en phpMyAdmin  
✅ Las tablas están optimizadas con índices en claves foráneas  

---

## 📞 Resumen de Archivos

| Archivo | Propósito |
|---------|-----------|
| `01_crear_base_datos.sql` | Crea la estructura de BD |
| `02_datos_prueba.sql` | Inserta datos de ejemplo |
| `03_consulta1_analisis_accidentes.sql` | Consulta SQL de accidentes |
| `04_consulta2_polizas_vehiculos.sql` | Consulta SQL de pólizas |
| `consultas.html` | Interfaz web moderna |
| `api.php` | Backend que conecta HTML y BD |
| `README.md` | Documentación técnica |
| `INSTALACION_RAPIDA.md` | Este archivo |

---

¡Listo! Sigue estos pasos y tendrás un sistema completo funcionando. 🚀
