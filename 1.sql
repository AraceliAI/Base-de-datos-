DROP DATABASE IF EXISTS tienda;
CREATE DATABASE tienda CHARACTER SET utf8mb4;
USE tienda;

CREATE TABLE fabricante (
 id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 nombre VARCHAR(100) NOT NULL
);

CREATE TABLE producto (
 id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 nombre VARCHAR(100) NOT NULL,
 precio DOUBLE NOT NULL,
 id_fabricante INT UNSIGNED,
 CONSTRAINT FK_producto_fabricante FOREIGN KEY (id_fabricante) REFERENCES fabricante (id)
);

INSERT INTO fabricante VALUES(1, 'Asus');
INSERT INTO fabricante VALUES(2, 'Lenovo');
INSERT INTO fabricante VALUES(3, 'Hewlett-Packard');
INSERT INTO fabricante VALUES(4, 'Samsung');
INSERT INTO fabricante VALUES(5, 'Seagate');
INSERT INTO fabricante VALUES(6, 'Crucial');
INSERT INTO fabricante VALUES(7, 'Gigabyte');
INSERT INTO fabricante VALUES(8, 'Huawei');
INSERT INTO fabricante VALUES(9, 'Xiaomi');
INSERT INTO producto VALUES(1, 'Disco duro SATA3 1TB', 86.99, 5);
INSERT INTO producto VALUES(2, 'Memoria RAM DDR4 8GB', 120, 6);
INSERT INTO producto VALUES(3, 'Disco SSD 1 TB', 150.99, 4);
INSERT INTO producto VALUES(4, 'GeForce GTX 1050Ti', 185, 7);
INSERT INTO producto VALUES(5, 'GeForce GTX 1080 Xtreme', 755, 6);
INSERT INTO producto VALUES(6, 'Monitor 24 LED Full HD', 202, 1);
INSERT INTO producto VALUES(7, 'Monitor 27 LED Full HD', 245.99, 1);
INSERT INTO producto VALUES(8, 'Portátil Yoga 520', 559, 2);
INSERT INTO producto VALUES(9, 'Portátil Ideapd 320', 444, 2);
INSERT INTO producto VALUES(10, 'Impresora HP Deskjet 3720', 59.99, 3);
INSERT INTO producto VALUES(11, 'Impresora HP Laserjet Pro M26nw', 180, 3);


-- pdf 1 / ej 1
select nombre
from producto;

-- pdf 1 / ej 2
select nombre, precio
from producto;

-- pdf 1 / ej 3
select *
from producto;

-- pdf 1 / ej 4
select nombre, precio as "€", precio * 0.16 as "$"
from producto; 

-- pdf 1 / ej 5
select nombre, precio as "€", precio * 0.16 as "$"
from producto;

-- pdf 1 / ej 6
select upper(nombre), precio
from producto;

-- pdf 1 / ej 7
select lower(nombre), precio
from producto;

-- pdf 1 / ej 8
select nombre as Completo, UPPER(SUBSTRING(nombre, 1, 2))as parcial
from fabricante;

-- pdf 1 / ej 9
select nombre, round(precio)
from producto;

-- pdf 1 / ej 10
select nombre, truncate(precio, 0)
from producto;

-- pdf 1 / ej 11
select	id_fabricante
from producto;

-- pdf 1 / ej 12
select id_fabricante as aparicionesReales, 

-- pdf 1 / ej 13


-- pdf 1 / ej 14


-- pdf 1 / ej 15


-- pdf 1 / ej 16


-- pdf 1 / ej 17


-- pdf 1 / ej 18


-- pdf 1 / ej 19


-- pdf 1 / ej 20


-- pdf 1 / ej 21


-- pdf 1 / ej 22