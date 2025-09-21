-- 1. Crear la base de datos
CREATE DATABASE ProyectoFinalBD22;
USE ProyectoFinalBD22;

-- 2. Roles de usuario
CREATE TABLE RolUsuario (
  ID_Rol    INT          NOT NULL PRIMARY KEY,
  NombreRol VARCHAR(50)  NOT NULL UNIQUE
);

INSERT INTO RolUsuario (ID_Rol ,NombreRol) VALUES
  (1,'SUPERADMIN'),
  (2,'ADMIN'),
  (3,'EMPLEADO');

-- 3. Proveedor
CREATE TABLE Proveedor (
  NIT_Proveedor      BIGINT      NOT NULL PRIMARY KEY,
  Nombre_Proveedor   VARCHAR(100),
  Apell_Pater_Provee VARCHAR(100),
  Apell_Matern_Provee VARCHAR(100),
  Teléfono           INT,
  Correo_Electrónico VARCHAR(100),
  Dirección          VARCHAR(255)
);

-- 4. Contacto
CREATE TABLE Contacto (
  NIT_Contacto               BIGINT      NOT NULL PRIMARY KEY,
  Nombre_Contact             VARCHAR(100),
  Apell_Patern_Cont          VARCHAR(100),
  Apell_Matern_Cont          VARCHAR(100),
  Teléfono_Contacto          INT,
  Correo_Electrónico_Contacto VARCHAR(100),
  Cargo_Contacto             VARCHAR(100),
  NIT_Proveedor              BIGINT,
  FOREIGN KEY (NIT_Proveedor) REFERENCES Proveedor(NIT_Proveedor) 
    ON DELETE CASCADE
);

-- 5. Sucursal
CREATE TABLE Sucursal (
  ID_Sucursal     INT         NOT NULL PRIMARY KEY,
  Nombre_Sucursal  VARCHAR(100),
  Direccion       VARCHAR(255),
  Teléfono        INT
);

-- 6. Empleado
CREATE TABLE Empleado (
  NIT_Empleado    BIGINT      NOT NULL PRIMARY KEY,
  Nombre_Empleado  VARCHAR(100),
  Apell_Pater_Emple  VARCHAR(100),
  Apell_Matern_Emple VARCHAR(100),
  Cargo           VARCHAR(100),
  Teléfono        INT,
  Correo_Electrónico  VARCHAR(100),
  ID_Sucursal     INT,
  FOREIGN KEY (ID_Sucursal) REFERENCES Sucursal (ID_Sucursal)
    ON DELETE SET NULL
);

-- 7. UsuariosSistema
CREATE TABLE UsuariosSistema (
  IdUsuario   INT          NOT NULL PRIMARY KEY,
  Usuario     VARCHAR(50)  NOT NULL UNIQUE,
  Contrasena  VARCHAR(255) NOT NULL,
  Estado      VARCHAR(10)  NOT NULL,
  ID_Rol      INT,
  NIT_Empleado BIGINT      UNIQUE,
  FOREIGN KEY (ID_Rol)      REFERENCES RolUsuario(ID_Rol)
    ON DELETE SET NULL,
  FOREIGN KEY (NIT_Empleado) REFERENCES Empleado(NIT_Empleado)
    ON DELETE SET NULL
);

-- 8. Categoría de Producto
CREATE TABLE Categoria_Producto (
  ID_Categoria   INT          NOT NULL PRIMARY KEY,
  Nombre_Categoria VARCHAR(100) NOT NULL
);

-- 9. Producto
CREATE TABLE Producto (
  ID_Producto     INT           NOT NULL  PRIMARY KEY,
  Nombre_Producto VARCHAR(100)  NOT NULL,
  Descripcion     TEXT,
  Precio_Unitario DECIMAL(10,2),
  Stock           INT,
  ID_Categoria    INT,
  FOREIGN KEY (ID_Categoria) REFERENCES Categoria_Producto(ID_Categoria)
    ON DELETE SET NULL
);

-- 10. Cliente
CREATE TABLE Cliente (
  CI             INT          NOT NULL PRIMARY KEY,
  Nombre_Cliente VARCHAR(100),
  Telefono       INT,
  Correo_Electronico VARCHAR(100)
);

-- 11. Compra_cli
CREATE TABLE Compra_cli (
  ID_CompraCli   INT           NOT NULL PRIMARY KEY,
  Fecha_Compra   DATE,
  Total_Compra   DECIMAL(10,2),
  Forma_Pago     VARCHAR(50),
  ID_Cliente     INT,
  NIT_Empleado   BIGINT,
  FOREIGN KEY (ID_Cliente)   REFERENCES Cliente(CI),
  FOREIGN KEY (NIT_Empleado) REFERENCES Empleado(NIT_Empleado)
);

-- 12. Detalle_CompraCli
CREATE TABLE Detalle_CompraCli (
  ID_DetalleCompraCli INT        NOT NULL PRIMARY KEY,
  ID_CompraCli        INT,
  ID_Producto         INT,
  Cantidad            INT,
  Precio_Unitario     DECIMAL(10,2),
  Subtotal            DECIMAL(10,2),
  FOREIGN KEY (ID_CompraCli)  REFERENCES Compra_cli(ID_CompraCli)
    ON DELETE CASCADE,
  FOREIGN KEY (ID_Producto)   REFERENCES Producto(ID_Producto)
    ON DELETE SET NULL
);

-- 13. Compra_Emple
CREATE TABLE Compra_Emple (
  ID_CompraEmple INT          NOT NULL PRIMARY KEY,
  Fecha_Compra   DATE,
  Total_Compra   DECIMAL(10,2),
  NIT_Proveedor  BIGINT,
  NIT_Empleado   BIGINT,
  FOREIGN KEY (NIT_Proveedor) REFERENCES Proveedor(NIT_Proveedor),
  FOREIGN KEY (NIT_Empleado)  REFERENCES Empleado(NIT_Empleado)
);

-- 14. Detalle_CompraEmple
CREATE TABLE Detalle_CompraEmple (
  ID_DetalleCompraEmple INT    NOT NULL PRIMARY KEY,
  ID_CompraEmple         INT,
  ID_Producto            INT,
  Cantidad              INT,
  Precio_Unitario        DECIMAL(10,2),
  Subtotal               DECIMAL(10,2),
  FOREIGN KEY (ID_CompraEmple) REFERENCES Compra_Emple(ID_CompraEmple)
    ON DELETE CASCADE,
  FOREIGN KEY (ID_Producto) REFERENCES Producto(ID_Producto)
    ON DELETE SET NULL
);

-- 15. Inventario
CREATE TABLE Inventario (
  ID_Inventario       INT     NOT NULL PRIMARY KEY,
  ID_Producto        INT,
  ID_Sucursal         INT,
  Stock_Disponible    INT,
  Fecha_Actualizacion DATE,
  FOREIGN KEY (ID_Producto) REFERENCES Producto(ID_Producto),
  FOREIGN KEY (ID_Sucursal) REFERENCES Sucursal(ID_Sucursal)
);

-- 16. Factura y Detalle_Factura
CREATE TABLE Factura (
  ID_Factura     INT          NOT NULL PRIMARY KEY,
  ID_CompraCli   INT,
  Fecha_Emision  DATE,
  NIT_Cliente    VARCHAR(20),
  Razon_Social   VARCHAR(150),
  Total_Factura  DECIMAL(10,2),
  FOREIGN KEY (ID_CompraCli) REFERENCES Compra_cli(ID_CompraCli)
);

CREATE TABLE Detalle_Factura (
  ID_DetalleFactura INT        NOT NULL PRIMARY KEY,
  ID_Factura        INT,
  ID_Producto       INT,
  Cantidad          INT,
  Precio_Unitario   DECIMAL(10,2),
  Subtotal          DECIMAL(10,2),
  FOREIGN KEY (ID_Factura)  REFERENCES Factura(ID_Factura)
    ON DELETE CASCADE,
  FOREIGN KEY (ID_Producto) REFERENCES Producto(ID_Producto)
    ON DELETE SET NULL
);

-- 1. Proveedor
INSERT INTO Proveedor VALUES
(1234567890, 'Outdoor', 'Proveedores', 'S.R.L.', '71234567', 'outdoor@gmail.com', 'Av. La Paz 1234, La Paz'),
(2345678901, 'Mountain', 'Gear', 'Importaciones', '71345678', 'mountaingear@gmail.com', 'Calle 8 No. 456, Cochabamba'),
(3456789012, 'Adventure', 'Equipments', 'S.A.', '71456789', 'adventureeq@gmail.com', 'Calle Oruro No. 789, Santa Cruz'),
(4567890123, 'Camping', 'Provisions', 'Ltda.', '71567890', 'campingprov@gmail.com', 'Av. Sucre 2345, Tarija'),
(5678901234, 'Summit', 'Supplies', 'S.A.', '71678901', 'summitsupplies@gmail.com', 'Calle Ayacucho No. 567, Oruro');

-- 2. Contacto
INSERT INTO Contacto VALUES
(1012345678, 'Carlos', 'Fernandez', 'Lopez', '71263928', 'cfernandez@gmail.com', 'Gerente de Ventas', 1234567890),
(1023456789, 'Laura', 'Gonzales', 'Perez', '71374929', 'lgonzales@gmail.com', 'Representante Comercial', 2345678901),
(1034567890, 'Miguel', 'Rojas', 'Vargas', '71485930', 'mrojas@gmail.com', 'Encargado de Compras', 3456789012),
(1045678901, 'Ana', 'Martinez', 'Gutierrez', '71596931', 'amartinez@gmail.com', 'Coordinadora Logística', 4567890123),
(1056789012, 'Jorge', 'Suarez', 'Mendoza', '71617932', 'jsuarez@gmail.com', 'Supervisor de Distribución', 5678901234);

-- 3. Sucursal
INSERT INTO Sucursal VALUES
(4001, 'Sucursal La Paz', 'Av. Mariscal Santa Cruz 1234', '71265928'),
(4002, 'Sucursal Cochabamba', 'Calle España No. 567', '71375929'),
(4003, 'Sucursal Santa Cruz', 'Av. Cristo Redentor No. 8910', '71485930'),
(4004, 'Sucursal Tarija', 'Av. Víctor Paz 456', '71596931'),
(4005, 'Sucursal Oruro', 'Calle 6 de Agosto No. 234', '71617932');

-- 4. Empleado
INSERT INTO Empleado VALUES
(9876543210, 'Luis', 'Morales', 'Cabrera', 'Vendedor', '71265928', 'lmorales@gmail.com', 4001),
(8765432109, 'Sofia', 'Garcia', 'Diaz', 'Cajera', '71375929', 'sgarcia@gmail.com', 4002),
(7654321098, 'Rafael', 'Quispe', 'Alvarez', 'Jefe de Almacén', '71485930', 'rquispe@gmail.com', 4003),
(6543210987, 'Veronica', 'Vargas', 'Torrez', 'Vendedor', '71595931', 'vvargas@gmail.com', 4004),
(5432109876, 'Rodrigo', 'Rojas', 'Mamani', 'Gerente de Tienda', '71675932', 'rrojas@gmail.com', 4005),
(4439260232, 'Juan', 'Tumiri', 'Barrionuevo', 'SuperAdmin', '73536834', 'tumiriba@gmail.com', 4001);

-- 5. UsuariosSistema
INSERT INTO UsuariosSistema (IdUsuario, Usuario, Contrasena, Estado, ID_Rol, NIT_Empleado) VALUES
(1,'admin', 'admin123', 'Activo', 2, 9876543210),
(2, 'empleado1', 'empleado123', 'Activo', 3, 8765432109),
(3, 'superadmin1', 'SuperAdmin586', 'Activo', 1, 4439260232);


-- 6. Categoría_Producto
INSERT INTO Categoria_Producto VALUES
(1, 'Carpas'),
(2, 'Accesorios para Campamento'),
(3, 'Colchones Inflables'),
(4, 'Sacos de Dormir'),
(5, 'Linternas');

-- 7. Producto
INSERT INTO Producto VALUES
(1001, 'Carpa Familiar', 'Carpa para 6 personas, impermeable', 350.00, 15, 1),
(1002, 'Carpa para Montaña', 'Carpa para 4 personas, resistente a vientos fuertes', 500.00, 10, 1),
(1003, 'Saco de Dormir', 'Saco de dormir térmico para bajas temperaturas', 120.00, 25, 4),
(1004, 'Colchón Inflable', 'Colchón inflable para 2 personas', 180.00, 20, 3),
(1005, 'Linterna Recargable', 'Linterna recargable con energía solar', 60.00, 30, 5);

-- 8. Cliente
INSERT INTO Cliente (CI, Nombre_Cliente, Telefono, Correo_Electronico) VALUES
(13631488, 'Juan Perez', '71263928', 'juanperez@gmail.com'),
(23631489, 'Maria Lopez', '71374929', 'marialopez@gmail.com'),
(33631490, 'Carlos Gutierrez', '71485930', 'carlosgutierrez@gmail.com'),
(43631491, 'Ana Mendoza', '71596931', 'anamendoza@gmail.com'),
(53631492, 'Sofia Suarez', '71617932', 'sofiasuarez@gmail.com');

-- 9. Compra_cli
INSERT INTO Compra_cli (ID_CompraCli, Fecha_Compra, Total_Compra, Forma_Pago, ID_Cliente, NIT_Empleado) VALUES
(2001, '2024-10-20', 700.00, 'Efectivo', 13631488, 9876543210),
(2002, '2024-10-21', 560.00, 'Tarjeta', 23631489, 8765432109),
(2003, '2024-10-22', 250.00, 'Transferencia', 33631490, 7654321098),
(2004, '2024-10-23', 360.00, 'Efectivo', 43631491, 6543210987),
(2005, '2024-10-24', 420.00, 'Tarjeta', 53631492, 5432109876);

-- 10. Detalle_CompraCli
INSERT INTO Detalle_CompraCli (ID_DetalleCompraCli, ID_CompraCli, ID_Producto, Cantidad, Precio_Unitario, Subtotal) VALUES
(3001, 2001, 1001, 2, 350.00, 700.00),
(3002, 2002, 1002, 1, 500.00, 500.00),
(3003, 2003, 1003, 2, 120.00, 240.00),
(3004, 2004, 1004, 2, 180.00, 360.00),
(3005, 2005, 1005, 7, 60.00, 420.00);

-- 11. Compra_Emple
INSERT INTO Compra_Emple (ID_CompraEmple, Fecha_Compra, Total_Compra, NIT_Proveedor, NIT_Empleado) VALUES
(6001, '2024-10-10', 1500.00, 1234567890, 9876543210),
(6002, '2024-10-11', 2000.00, 2345678901, 8765432109),
(6003, '2024-10-12', 1800.00, 3456789012, 7654321098),
(6004, '2024-10-13', 2200.00, 4567890123, 6543210987),
(6005, '2024-10-14', 2500.00, 5678901234, 5432109876);

-- 12. Detalle_CompraEmple
INSERT INTO Detalle_CompraEmple (ID_DetalleCompraEmple, ID_CompraEmple, ID_Producto, Cantidad, Precio_Unitario, Subtotal) VALUES
(7001, 6001, 1001, 3, 350.00, 1050.00),
(7002, 6002, 1002, 4, 500.00, 2000.00),
(7003, 6003, 1003, 5, 120.00, 600.00),
(7004, 6004, 1004, 6, 180.00, 1080.00),
(7005, 6005, 1005, 8, 60.00, 480.00);

-- 13. Inventario
INSERT INTO Inventario (ID_Inventario, ID_Producto, ID_Sucursal, Stock_Disponible, Fecha_Actualizacion) VALUES
(8001, 1001, 4001, 5, '2024-10-15'),
(8002, 1002, 4002, 3, '2024-10-15'),
(8003, 1003, 4003, 10, '2024-10-15'),
(8004, 1004, 4004, 6, '2024-10-15'),
(8005, 1005, 4005, 15, '2024-10-15');

-- 14. Factura
INSERT INTO Factura (ID_Factura, ID_CompraCli, Fecha_Emision, NIT_Cliente, Razon_Social, Total_Factura) VALUES
(5001, 2001, '2024-10-20', '13631488', 'Juan Perez', 700.00),
(5002, 2002, '2024-10-21', '23631489', 'Maria Lopez', 560.00),
(5003, 2003, '2024-10-22', '33631490', 'Carlos Gutierrez', 250.00),
(5004, 2004, '2024-10-23', '43631491', 'Ana Mendoza', 360.00),
(5005, 2005, '2024-10-24', '53631492', 'Sofia Suarez', 420.00);

INSERT INTO Detalle_Factura (ID_DetalleFactura, ID_Factura, ID_Producto, Cantidad, Precio_Unitario, Subtotal)
VALUES 
  (1, 5001, 1001, 2, 350.00, 700.00),   -- 2 x 350.00 = 700.00
  (2, 5002, 1003, 1, 120.00, 120.00),   -- 1 x 120.00 = 120.00
  (3, 5003, 1002, 1, 500.00, 500.00),   -- 1 x 500.00 = 500.00
  (4, 5004, 1004, 2, 180.00, 360.00),   -- 2 x 180.00 = 360.00
  (5, 5005, 1005, 3, 60.00, 180.00);   -- 3 x 60.00 = 180.00

  SELECT 
  e.NIT_Empleado,
  CONCAT(e.Nombre_Empleado, ' ', e.Apell_Pater_Emple, ' ', e.Apell_Matern_Emple) AS NombreCompleto,
  e.Cargo,
  e.Teléfono,
  e.Correo_Electrónico,
  e.ID_Sucursal,
  us.Usuario AS UsuarioSistema
FROM Empleado e
LEFT JOIN UsuariosSistema us ON e.NIT_Empleado = us.NIT_Empleado;

select * from UsuariosSistema

SELECT * FROM Empleado

SELECT * FROM Producto


SELECT 
  cli.Nombre_Cliente AS Cliente,
  pro.Nombre_Producto AS Producto_Comprado,
  dc.Subtotal AS Total_Pagado,
  CONCAT(emp.Nombre_Empleado, ' ', emp.Apell_Pater_Emple, ' ', emp.Apell_Matern_Emple) AS Empleado_Vendedor,
  cc.Fecha_Compra AS Fecha
FROM Compra_cli cc
JOIN Cliente cli ON cc.ID_Cliente = cli.CI
JOIN Empleado emp ON cc.NIT_Empleado = emp.NIT_Empleado
JOIN Detalle_CompraCli dc ON cc.ID_CompraCli = dc.ID_CompraCli
JOIN Producto pro ON dc.ID_Producto = pro.ID_Producto
ORDER BY cc.Fecha_Compra DESC;





SELECT 
    f.ID_Factura,
    c.Nombre_Cliente,
    p.Nombre_Producto,
    df.Cantidad,
    df.Subtotal,
    e.Nombre_Empleado,
    f.Fecha_Emision
FROM Factura f
JOIN Compra_cli cc ON f.ID_CompraCli = cc.ID_CompraCli
JOIN Cliente c ON cc.ID_Cliente = c.CI
JOIN Empleado e ON cc.NIT_Empleado = e.NIT_Empleado
JOIN Detalle_Factura df ON f.ID_Factura = df.ID_Factura
JOIN Producto p ON df.ID_Producto = p.ID_Producto


SELECT 
    ce.ID_CompraEmple,
    pr.Nombre_Proveedor,
    p.Nombre_Producto,
    dce.Cantidad,
    dce.Subtotal,
    e.Nombre_Empleado,
    ce.Fecha_Compra
FROM Compra_Emple ce
JOIN Proveedor pr ON ce.NIT_Proveedor = pr.NIT_Proveedor
JOIN Empleado e ON ce.NIT_Empleado = e.NIT_Empleado
JOIN Detalle_CompraEmple dce ON ce.ID_CompraEmple = dce.ID_CompraEmple
JOIN Producto p ON dce.ID_Producto = p.ID_Producto

SELECT 
    cl.CI,
    cl.Nombre_Cliente,
    cl.Telefono,
    cl.Correo_Electronico,
    p.Nombre_Producto
FROM Cliente cl
JOIN Compra_cli c ON cl.CI = c.ID_Cliente
JOIN Detalle_CompraCli dcc ON c.ID_CompraCli = dcc.ID_CompraCli
JOIN Producto p ON dcc.ID_Producto = p.ID_Producto;

SELECT * FROM Detalle_Factura;


SELECT * FROM UsuariosSistema