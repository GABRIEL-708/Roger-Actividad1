# Base de Datos de Seguro de Autos - Proyecto Completo

## Descripción General
Este proyecto contiene una base de datos completa para gestionar un seguro de autos, con tablas, datos de prueba y consultas especializadas.

## Archivos Incluidos

### 1. `01_crear_base_datos.sql`
Crea la estructura de la base de datos con las siguientes tablas:
- **Personas**: Información de asegurados
- **Vehículos**: Datos de vehículos registrados
- **Pólizas**: Información de cobertura y pólizas
- **Accidentes**: Registro de accidentes
- **Infracciones**: Registro de infracciones de tránsito

### 2. `02_datos_prueba.sql`
Inserta datos de ejemplo para pruebas:
- 8 personas
- 8 vehículos
- 8 pólizas
- 10 accidentes
- 10 infracciones

### 3. `03_consulta1_analisis_accidentes.sql`
**Consulta 1** - Análisis completo que incluye:
- ✅ Número total de accidentes
- ✅ Número total de infracciones
- ✅ Horas donde surgen más accidentes
- ✅ Municipios con más frecuencias de accidentes (incluye Kanasín)
- ✅ Personas con mayor índice de accidentes (Top 5)
- ✅ Personas con menor índice de accidentes (Top 5)

### 4. `04_consulta2_polizas_vehiculos.sql`
**Consulta 2** - Información integral que muestra:
- ✅ Nombre de la persona
- ✅ Número de la póliza
- ✅ Fecha de compra de la póliza
- ✅ Atributos del vehículo (marca, modelo, año, placa, tipo, color)
- Información adicional de riesgos (accidentes e infracciones por persona)

## Estructura de la Base de Datos

### Tabla: Personas
```
PersonaID (INT, PK)
Nombre (VARCHAR)
Apellido (VARCHAR)
Cedula (VARCHAR, UNIQUE)
Telefono (VARCHAR)
Email (VARCHAR)
Municipio (VARCHAR)
FechaNacimiento (DATE)
```

### Tabla: Vehículos
```
VehiculoID (INT, PK)
PersonaID (INT, FK)
Marca (VARCHAR)
Modelo (VARCHAR)
Año (INT)
Placa (VARCHAR, UNIQUE)
TipoVehiculo (VARCHAR)
Color (VARCHAR)
```

### Tabla: Pólizas
```
PolizaID (INT, PK)
PersonaID (INT, FK)
VehiculoID (INT, FK)
NumeroPoliza (VARCHAR, UNIQUE)
FechaCompra (DATE)
FechaVencimiento (DATE)
Monto (DECIMAL)
TipoCobertura (VARCHAR)
Estado (VARCHAR)
```

### Tabla: Accidentes
```
AccidenteID (INT, PK)
PersonaID (INT, FK)
VehiculoID (INT, FK)
FechaAccidente (DATETIME)
HoraAccidente (TIME)
Municipio (VARCHAR)
Descripcion (TEXT)
DanosVehiculo (DECIMAL)
```

### Tabla: Infracciones
```
InfraccionID (INT, PK)
PersonaID (INT, FK)
VehiculoID (INT, FK)
FechaInfraccion (DATE)
TipoInfraccion (VARCHAR)
Municipio (VARCHAR)
Monto (DECIMAL)
Descripcion (TEXT)
```

## Cómo Usar

### Paso 1: Crear la Base de Datos
```sql
SOURCE 01_crear_base_datos.sql;
```

### Paso 2: Insertar Datos de Prueba
```sql
SOURCE 02_datos_prueba.sql;
```

### Paso 3: Ejecutar Consultas
Para la Consulta 1 (Análisis de accidentes):
```sql
SOURCE 03_consulta1_analisis_accidentes.sql;
```

Para la Consulta 2 (Pólizas y vehículos):
```sql
SOURCE 04_consulta2_polizas_vehiculos.sql;
```

## Datos de Muestra Incluidos

### Municipios Cubiertos:
- **Kanasín** (con mayor frecuencia de accidentes)
- Mérida
- Valladolid

### Tipos de Vehículos:
- Sedanes: Honda Civic, Toyota Corolla, Ford Fiesta, Chevrolet Spark, Volkswagen Jetta, Nissan Versa, Hyundai Elantra
- SUV: Mazda CX-5

### Tipos de Cobertura:
- Cobertura Completa
- Responsabilidad Civil

### Tipos de Infracciones:
- Exceso de velocidad
- No respetar semáforo
- Estacionamiento prohibido
- No usar cinturón
- Falta de documentos

## Notas Importantes

- Los datos de prueba incluyen especialmente casos en **Kanasín** como municipio de mayor incidencia
- Las fechas de los accidentes van desde agosto 2024 hasta enero 2025
- Se incluyen múltiples accidentes para la misma persona para demostrar índices de riesgo
- Las infracciones se correlacionan con los accidentes para mayor realismo
- Los montos de pólizas y daños son ficticios y solo para propósitos educativos

## Mejoras Sugeridas

Para expandir este proyecto, puedes:
1. Agregar una tabla de "Reclamaciones" para gestionar seguros
2. Agregar una tabla de "Terceros" involucrados en accidentes
3. Crear vistas para reportes específicos
4. Implementar triggers para actualizar automáticamente estados
5. Agregar más registros históricos para análisis más profundos

---
**Proyecto creado en:** 15 de enero de 2026
