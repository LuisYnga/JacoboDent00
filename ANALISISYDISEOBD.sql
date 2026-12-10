-- =============================================
-- CREAR BASE DE DATOS
-- =============================================

CREATE DATABASE JacoboDent;
GO

USE JacoboDent;
GO


-- =============================================
-- 1. CLIENTE
-- =============================================

CREATE TABLE Cliente (
    Id_Cliente INT NOT NULL,
    Nombres VARCHAR(80) NOT NULL,
    Apellidos VARCHAR(80) NOT NULL,
    Tipo_Documento VARCHAR(20) NOT NULL,
    Num_Documento VARCHAR(20) NOT NULL,
    Correo VARCHAR(100),
    Direccion VARCHAR(150),
    Fecha_Registro DATE NOT NULL,
    Telefono VARCHAR(15),
    Estado VARCHAR(15) NOT NULL,

    CONSTRAINT PK_Cliente PRIMARY KEY (Id_Cliente)
);
GO


-- =============================================
-- 2. ODONTOLOGO
-- =============================================

CREATE TABLE Odontologo (
    Id_Odontologo INT NOT NULL,
    Nombres VARCHAR(80) NOT NULL,
    Apellidos VARCHAR(80) NOT NULL,
    Num_Colegiatura VARCHAR(20) NOT NULL,
    Especialidad VARCHAR(60),
    Telefono VARCHAR(15),
    Correo VARCHAR(100),
    Estado VARCHAR(15) NOT NULL,

    CONSTRAINT PK_Odontologo PRIMARY KEY (Id_Odontologo)
);
GO


-- =============================================
-- 3. ASISTENTE DENTAL
-- =============================================

CREATE TABLE AsistenteDental (
    Id_Asistente INT NOT NULL,
    Nombres VARCHAR(80) NOT NULL,
    Apellidos VARCHAR(80) NOT NULL,
    DNI VARCHAR(15) NOT NULL,
    Telefono VARCHAR(15),
    Correo VARCHAR(100),
    Estado VARCHAR(15) NOT NULL,

    CONSTRAINT PK_AsistenteDental PRIMARY KEY (Id_Asistente)
);
GO


-- =============================================
-- 4. ODON ASIGN
-- =============================================

CREATE TABLE OdonAsign (
    Id_OdonAsign INT NOT NULL,
    Id_Odontologo INT NOT NULL,

    CONSTRAINT PK_OdonAsign PRIMARY KEY (Id_OdonAsign),

    CONSTRAINT FK_OdonAsign_Odontologo
        FOREIGN KEY (Id_Odontologo)
        REFERENCES Odontologo(Id_Odontologo)
);
GO


-- =============================================
-- 5. ASISTEN ASIGN
-- =============================================

CREATE TABLE AsistenAsign (
    Id_AsistenAsign INT NOT NULL,
    Id_Asistente INT NOT NULL,

    CONSTRAINT PK_AsistenAsign PRIMARY KEY (Id_AsistenAsign),

    CONSTRAINT FK_AsistenAsign_Asistente
        FOREIGN KEY (Id_Asistente)
        REFERENCES AsistenteDental(Id_Asistente)
);
GO


-- =============================================
-- 6. UNIDAD
-- =============================================

CREATE TABLE Unidad (
    Id_Unidad INT NOT NULL,
    Nombre_Unidad VARCHAR(20),

    CONSTRAINT PK_Unidad PRIMARY KEY (Id_Unidad)
);
GO


-- =============================================
-- 7. TIPOINSUMO
-- =============================================

CREATE TABLE TipoInsumo (
    Id_TipoInsumo INT NOT NULL,
    Nombre_Tipo VARCHAR(60) NOT NULL,

    CONSTRAINT PK_TipoInsumo PRIMARY KEY (Id_TipoInsumo)
);
GO


-- =============================================
-- 8. PROVEEDOR
-- =============================================

CREATE TABLE Proveedor (
    Id_Proveedor INT NOT NULL,
    Nombre_Proveedor VARCHAR(150) NOT NULL,
    Dirección_Proveedor VARCHAR(255) NOT NULL,
    RUC_Proveedor VARCHAR(20) NOT NULL,

    CONSTRAINT PK_Proveedor PRIMARY KEY (Id_Proveedor)
);
GO


-- =============================================
-- 9. CITA
-- =============================================

CREATE TABLE Cita (
    Id_Cita INT NOT NULL,
    Id_OdonAsign INT NOT NULL,
    Id_AsistenAsign INT NOT NULL,
    Id_Cliente INT NOT NULL,
    Fecha_Cita DATE NOT NULL,
    Hora_Cita TIME NOT NULL,
    Fin_Cita TIME NOT NULL,
    Estado_Cita VARCHAR(20) NOT NULL,
    Fecha_Registro DATETIME NOT NULL,

    CONSTRAINT PK_Cita PRIMARY KEY (Id_Cita),

    CONSTRAINT FK_Cita_OdonAsign
        FOREIGN KEY (Id_OdonAsign)
        REFERENCES OdonAsign(Id_OdonAsign),

    CONSTRAINT FK_Cita_AsistenAsign
        FOREIGN KEY (Id_AsistenAsign)
        REFERENCES AsistenAsign(Id_AsistenAsign),

    CONSTRAINT FK_Cita_Cliente
        FOREIGN KEY (Id_Cliente)
        REFERENCES Cliente(Id_Cliente)
);
GO


-- =============================================
-- 10. INSUMO
-- =============================================

CREATE TABLE Insumo (
    Id_Insumo INT NOT NULL,
    Id_Unidad INT NOT NULL,
    Id_TipoInsumo INT NOT NULL,
    Nombre_Insumo VARCHAR(80) NOT NULL,
    Cantidad_Disponible DECIMAL(10,2) NOT NULL,
    Descripcion VARCHAR(200),
    Estado VARCHAR(15) NOT NULL,
    Stock_Minimo DECIMAL(10,2) NOT NULL,

    CONSTRAINT PK_Insumo PRIMARY KEY (Id_Insumo),

    CONSTRAINT FK_Insumo_Unidad
        FOREIGN KEY (Id_Unidad)
        REFERENCES Unidad(Id_Unidad),

    CONSTRAINT FK_Insumo_TipoInsumo
        FOREIGN KEY (Id_TipoInsumo)
        REFERENCES TipoInsumo(Id_TipoInsumo)
);
GO


-- =============================================
-- 11. LISTAINSUMOS
-- =============================================
-- IMPORTANTE:
-- La FK Id_Cita está aquí, tal como aparece
-- en tu diagrama.

CREATE TABLE ListaInsumos (
    Id_ListaInsumos INT NOT NULL,
    Id_Unidad INT NOT NULL,
    Id_Cita INT NOT NULL,
    Id_Insumo INT NOT NULL,
    Cantidad_Usada DECIMAL(10,2) NOT NULL,

    CONSTRAINT PK_ListaInsumos
        PRIMARY KEY (Id_ListaInsumos),

    CONSTRAINT FK_ListaInsumos_Unidad
        FOREIGN KEY (Id_Unidad)
        REFERENCES Unidad(Id_Unidad),

    CONSTRAINT FK_ListaInsumos_Cita
        FOREIGN KEY (Id_Cita)
        REFERENCES Cita(Id_Cita),

    CONSTRAINT FK_ListaInsumos_Insumo
        FOREIGN KEY (Id_Insumo)
        REFERENCES Insumo(Id_Insumo)
);
GO


-- =============================================
-- 12. PROVEEDORSOLICITUDES
-- =============================================

CREATE TABLE ProveedorSolicitudes (
    Id_ProveedorSolicitudes INT NOT NULL,
    Id_Unidad INT NOT NULL,
    Id_Insumo INT NOT NULL,
    Id_Proveedor INT NOT NULL,
    Cantidad_Solicitada VARCHAR(50) NOT NULL,
    Precio_Solicitud DECIMAL(10,2) NOT NULL,
    Fecha_Solicitada DATE NOT NULL,
    Fecha_Entregada_Estimada DATE NOT NULL,
    Estado_Solicitud VARCHAR(15) NOT NULL,

    CONSTRAINT PK_ProveedorSolicitudes
        PRIMARY KEY (Id_ProveedorSolicitudes),

    CONSTRAINT FK_ProveedorSolicitudes_Unidad
        FOREIGN KEY (Id_Unidad)
        REFERENCES Unidad(Id_Unidad),

    CONSTRAINT FK_ProveedorSolicitudes_Insumo
        FOREIGN KEY (Id_Insumo)
        REFERENCES Insumo(Id_Insumo),

    CONSTRAINT FK_ProveedorSolicitudes_Proveedor
        FOREIGN KEY (Id_Proveedor)
        REFERENCES Proveedor(Id_Proveedor)
);
GO