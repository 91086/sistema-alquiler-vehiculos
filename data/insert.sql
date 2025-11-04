INSERT INTO Cliente (id_cliente, nombre, dni, telefono, email) VALUES
(1, 'Ana García', '25874136', '3514445555', 'ana.garcia@gmail.com'),
(2, 'Juan Pérez', '30123456', '3516667777', 'juan.perez@gmail.com'),
(3, 'Franco Garcia', '20568723', '351877800', 'franco.garcia@gmail.com');

INSERT INTO Empleado (id_empleado, nombre, dni, telefono, email, cargo) VALUES
(101, 'Martín López', '18987654', '3511112222', 'm.lopez@cardoba.com', 'Gerente'),
(102, 'Sofía Rodríguez', '35432109', '3513334444', 's.rodriguez@cardoba.com', 'Atención al Cliente'),
(103, 'Lucas Perez', '40125789', '3547979721', 'l.perez@cardoba.com', 'Atención al Cliente');

INSERT INTO Vehiculo (id_vehiculo, marca, modelo, patente, anio, kilometraje_actual, estado) VALUES
(201, 'Toyota', 'Corolla', 'AA123BC', 2022, 1000, 'Disponible'),
(202, 'Ford', 'Focus', 'AD456FG', 2020, 1000, 'En Alquiler'),
(203, 'Chevrolet', 'Cruze', 'AB789CD', 2021, 1000, 'Mantenimiento');

INSERT INTO Usuario (id_usuario, id_empleado, nombre_usuario, contrasenia) VALUES
(301, 101, 'mlopez', 'pass123'),
(302, 102, 'srodriguez', 'pass456'),
(303, 103, 'lperez', 'pass789');

INSERT INTO Mantenimiento (id_mantenimiento, id_vehiculo, fecha_inicio, fecha_fin, tipo, costo) VALUES
(401, 203, '2025-10-20 09:00:00', '2025-10-22 17:00:00', 'Preventivo', 5000.00),
(402, 202, '2025-09-01 10:00:00', '2025-09-01 12:00:00', 'Revisión General', 1200.50);

INSERT INTO Alquiler (id_alquiler, id_cliente, id_vehiculo, id_empleado, fecha_hora_inicio, fecha_hora_fin, monto, estado, fecha_creacion, fecha_confirmacion, fecha_cancelacion, kilometraje_inicio, kilometraje_fin) VALUES
(501, 1, 202, 102, '2025-11-01 10:00:00', '2025-11-05 10:00:00', 35000.00, 'Finalizado', '2025-10-30 15:30:00', '2025-10-31 09:00:00', NULL, 45200.00, 46000.00),
(502, 2, 201, 102, '2025-10-25 14:00:00', '2025-10-27 14:00:00', 14000.00, 'Finalizado', '2025-10-20 10:00:00', '2025-10-20 10:00:00', NULL, 15000.5, 15500.50),
(503, 3, 201, 103, '2025-11-01 12:00:00', '2025-11-02 12:00:00', 19000.00, 'Finalizado', '2025-11-01 11:00:00', '2025-11-01 11:00:00', NULL, 18000.0, 18500.00);

INSERT INTO Factura (id_factura, id_alquiler, fecha_emision, total, metodo_pago, estado) VALUES
(601, 501, '2025-11-05 10:30:00', 35000.00, 'Tarjeta de Débito', 'Pagada'),
(602, 502, '2025-10-27 14:30:00', 14000.00, 'Tarjeta de Crédito', 'Pagada'),
(603, 503, '2025-11-02 12:30:00', 19500.00, 'Efectivo', 'Pagada');

INSERT INTO Incidente (id_incidente, id_alquiler, descripcion, monto) VALUES
(701, 502, 'Rayón menor en puerta del conductor', 5000.00);