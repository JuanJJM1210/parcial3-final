BEGIN TRANSACTION;
CREATE TABLE IF NOT EXISTS "Clientes" (
	"id"	INTEGER,
	"nombre"	TEXT NOT NULL,
	"correo"	TEXT NOT NULL UNIQUE,
	"telefono"	TEXT,
	PRIMARY KEY("id" AUTOINCREMENT)
);
CREATE TABLE IF NOT EXISTS "Detalles_Pedido" (
	"id"	INTEGER,
	"pedido_id"	INTEGER NOT NULL,
	"producto_id"	INTEGER NOT NULL,
	"cantidad"	INTEGER NOT NULL,
	"precio_unitario"	REAL NOT NULL,
	"subtotal"	REAL NOT NULL,
	PRIMARY KEY("id" AUTOINCREMENT),
	FOREIGN KEY("pedido_id") REFERENCES "Pedidos"("id") ON DELETE CASCADE,
	FOREIGN KEY("producto_id") REFERENCES "Productos"("id")
);
CREATE TABLE IF NOT EXISTS "Pedidos" (
	"id"	INTEGER,
	"cliente_id"	INTEGER NOT NULL,
	"fecha"	TEXT NOT NULL DEFAULT (datetime('now')),
	"total"	REAL NOT NULL,
	PRIMARY KEY("id" AUTOINCREMENT),
	FOREIGN KEY("cliente_id") REFERENCES "Clientes"("id") ON DELETE CASCADE
);
CREATE TABLE IF NOT EXISTS "Productos" (
	"id"	INTEGER,
	"nombre"	TEXT NOT NULL,
	"precio"	REAL NOT NULL,
	"stock"	INTEGER NOT NULL,
	PRIMARY KEY("id" AUTOINCREMENT)
);
INSERT INTO "Clientes" VALUES (1,'Juan Jimenez','juan.jimenezm@upb.edu.co','3142548856');
INSERT INTO "Clientes" VALUES (2,'Valentina Muñoz','valenmuñoz.ort@gmail.com','3004230578');
INSERT INTO "Clientes" VALUES (3,'Juan Jimenez','juan.jimenezm@upb.com','3004230477');
INSERT INTO "Clientes" VALUES (4,'Valentina Muñoz','valenmuñoz@upb.com','3142549985');
INSERT INTO "Detalles_Pedido" VALUES (1,1,2,3,14.23,45.59);
INSERT INTO "Detalles_Pedido" VALUES (2,1,2,3,8.5,8.5);
INSERT INTO "Detalles_Pedido" VALUES (3,1,2,3,20.0,45.0);
INSERT INTO "Detalles_Pedido" VALUES (4,1,2,4,11.0,15.0);
INSERT INTO "Pedidos" VALUES (1,1,'2026-03-18',40.23);
INSERT INTO "Pedidos" VALUES (2,1,'2026-03-18',70.0);
INSERT INTO "Productos" VALUES (1,'Camisa',23.45,34);
INSERT INTO "Productos" VALUES (2,'Pantalón',50.0,21);
INSERT INTO "Productos" VALUES (3,'Buso',60.56,15);
INSERT INTO "Productos" VALUES (4,'Camisa',50.0,35);
INSERT INTO "Productos" VALUES (5,'Pantalon',55.0,40);
INSERT INTO "Productos" VALUES (6,'Buso',125.0,24);
COMMIT;
