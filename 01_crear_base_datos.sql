-- Base de datos de Seguro de Autos
-- Crear la base de datos
CREATE DATABASE SeguroAutos;
USE SeguroAutos;

-- Tabla de Personas
CREATE TABLE Personas (
    PersonaID INT PRIMARY KEY AUTO_INCREMENT,
    Nombre VARCHAR(100) NOT NULL,
    Apellido VARCHAR(100) NOT NULL,
    Cedula VARCHAR(20) UNIQUE NOT NULL,
    Telefono VARCHAR(20),
    Email VARCHAR(100),
    Municipio VARCHAR(100),
    FechaNacimiento DATE
);

-- Tabla de Vehículos
CREATE TABLE Vehiculos (
    VehiculoID INT PRIMARY KEY AUTO_INCREMENT,
    PersonaID INT NOT NULL,
    Marca VARCHAR(50),
    Modelo VARCHAR(50),
    Año INT,
    Placa VARCHAR(20) UNIQUE,
    TipoVehiculo VARCHAR(50),
    Color VARCHAR(30),
    FOREIGN KEY (PersonaID) REFERENCES Personas(PersonaID)
);

-- Tabla de Pólizas
CREATE TABLE Polizas (
    PolizaID INT PRIMARY KEY AUTO_INCREMENT,
    PersonaID INT NOT NULL,
    VehiculoID INT NOT NULL,
    NumeroPoliza VARCHAR(50) UNIQUE NOT NULL,
    FechaCompra DATE NOT NULL,
    FechaVencimiento DATE,
    Monto DECIMAL(10, 2),
    TipoCobertura VARCHAR(100),
    Estado VARCHAR(50),
    FOREIGN KEY (PersonaID) REFERENCES Personas(PersonaID),
    FOREIGN KEY (VehiculoID) REFERENCES Vehiculos(VehiculoID)
);

-- Tabla de Accidentes
CREATE TABLE Accidentes (
    AccidenteID INT PRIMARY KEY AUTO_INCREMENT,
    PersonaID INT NOT NULL,
    VehiculoID INT NOT NULL,
    FechaAccidente DATETIME NOT NULL,
    HoraAccidente TIME,
    Municipio VARCHAR(100),
    Descripcion TEXT,
    DanosVehiculo DECIMAL(10, 2),
    FOREIGN KEY (PersonaID) REFERENCES Personas(PersonaID),
    FOREIGN KEY (VehiculoID) REFERENCES Vehiculos(VehiculoID)
);

-- Tabla de Infracciones
CREATE TABLE Infracciones (
    InfraccionID INT PRIMARY KEY AUTO_INCREMENT,
    PersonaID INT NOT NULL,
    VehiculoID INT NOT NULL,
    FechaInfraccion DATE NOT NULL,
    TipoInfraccion VARCHAR(100),
    Municipio VARCHAR(100),
    Monto DECIMAL(10, 2),
    Descripcion TEXT,
    FOREIGN KEY (PersonaID) REFERENCES Personas(PersonaID),
    FOREIGN KEY (VehiculoID) REFERENCES Vehiculos(VehiculoID)
);
