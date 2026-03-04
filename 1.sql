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
select distinct id_fabricante
from producto;

-- pdf 1 / ej 13
select nombre
from producto
where id_fabricante = 2;


-- pdf 1 / ej 14
select nombre
from producto
where precio <= 120;


-- pdf 1 / ej 15
select nombre
from producto
where precio >= 400;


-- pdf 1 / ej 16
select nombre 
from producto
where precio != 400 and precio < 400; 


-- pdf 1 / ej 17
select nombre
from producto
where precio >=80 and precio <= 400;

select nombre
from producto
where precio between 80 and 400; 

-- pdf 1 / ej 18
select nombre 
from producto
where precio >= 60 and precio <= 200;

select nombre 
from producto
where precio between 60 and 200; 

-- pdf 1 / ej 19
select nombre
from producto 
where precio > 200 and id_fabricante = 6; 

-- pdf 1 / ej 20
select nombre 
from producto
where id_fabricante = 1 or id_fabricante = 3 or id_fabricante = 5;

-- pdf 1 / ej 21
select nombre 
from producto 
where id_fabricante in ('1','3','5');

-- pdf 1 / ej 22
select nombre, precio * 100 as cent
from producto;

-- pdf 1 / ej 23
select nombre, truncate (precio * 0.21, 2 ) as ConIVA, precio
from producto;

-- pdf 1 / ej 24
select nombre
from fabricante
where nombre  like 'S%';

-- pdf 1 / ej 25
select nombre
from fabricante
where nombre like '%e';

-- pdf 1 / ej 26
select nombre
from fabricante
where nombre like '%w%';

-- pdf 1 / ej 27
select nombre
from fabricante
where nombre like '____';

-- pdf 1 / ej 28
select nombre
from producto
where nombre like '%Portátil%';

-- pdf 1 / ej 29
select nombre 
from producto
where nombre like '%Monitor%' and precio <215;

-- pdf 1 / ej 30
select nombre
from producto 
where id_fabricante is null; 

-- pdf 1 / ej 31
select nombre
from fabricante
order by nombre; 

-- pdf 1 / ej 32


-- pdf 1 / ej 33


-- pdf 1 / ej 34


-- pdf 1 / ej 35


-- pdf 1 / ej 36


-- pdf 1 / ej 37


-- pdf 1 / ej 38


