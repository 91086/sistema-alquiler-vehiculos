CREATE TABLE Cliente (
    id_cliente INTEGER PRIMARY KEY,
    nombre TEXT,
    dni TEXT UNIQUE,
    telefono TEXT,
    email TEXT
);

CREATE TABLE Empleado (
    id_empleado INTEGER PRIMARY KEY,
    nombre TEXT,
    dni TEXT UNIQUE,
    telefono TEXT,
    email TEXT,
    cargo TEXT
);

CREATE TABLE Usuario (
    id_usuario INTEGER PRIMARY KEY,
    id_empleado INTEGER NOT NULL,
    nombre_usuario TEXT UNIQUE,
    contrasenia TEXT,
    
    FOREIGN KEY (id_empleado) 
		REFERENCES Empleado(id_empleado)
		ON UPDATE CASCADE
);

CREATE TABLE Vehiculo (
    id_vehiculo INTEGER PRIMARY KEY,
    marca TEXT,
    modelo TEXT,
    patente TEXT UNIQUE,
    anio INTEGER,
    kilometraje_actual REAL,
    estado TEXT
);

CREATE TABLE Mantenimiento (
    id_mantenimiento INTEGER PRIMARY KEY,
    id_vehiculo INTEGER NOT NULL, 
    fecha_inicio TEXT, 
    fecha_fin TEXT,
    tipo TEXT,
    costo REAL,
    
    FOREIGN KEY (id_vehiculo) 
		REFERENCES Vehiculo(id_vehiculo)
		ON UPDATE CASCADE
);

CREATE TABLE Alquiler (
    id_alquiler INTEGER PRIMARY KEY,
    id_cliente INTEGER NOT NULL,
    id_vehiculo INTEGER NOT NULL,
    id_empleado INTEGER,
    fecha_hora_inicio TEXT,
    fecha_hora_fin TEXT,
    monto REAL,
    estado TEXT,
    fecha_creacion TEXT,
    fecha_confirmacion TEXT,
    fecha_cancelacion TEXT,
    kilometraje_inicio REAL,
    kilometraje_fin REAL,
    
    FOREIGN KEY (id_cliente) 
        REFERENCES Cliente(id_cliente)
        ON UPDATE CASCADE
        
    FOREIGN KEY (id_vehiculo) 
        REFERENCES Vehiculo(id_vehiculo)
        ON UPDATE CASCADE
        
    FOREIGN KEY (id_empleado) 
        REFERENCES Empleado(id_empleado)
        ON UPDATE CASCADE
);

CREATE TABLE Factura (
    id_factura INTEGER PRIMARY KEY,
    id_alquiler INTEGER NOT NULL,
    fecha_emision TEXT,
    total REAL,
    metodo_pago TEXT,
    estado TEXT,
    
    FOREIGN KEY (id_alquiler) 
        REFERENCES Alquiler(id_alquiler)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Incidente (
    id_incidente INTEGER PRIMARY KEY,
    id_alquiler INTEGER NOT NULL,
    descripcion TEXT,
    monto REAL,
    
    FOREIGN KEY (id_alquiler) 
        REFERENCES Alquiler(id_alquiler)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);