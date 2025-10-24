-- activar verificación de foreign keys (ejecutar cada sesión)
pragma foreign_keys = on;

-- crear tablas de ejemplo
create table if not exists clientes (
  id integer primary key autoincrement,
  nombre text not null,
  direccion text,
  ciudad text,
  telefono text
);

create table if not exists productos (
  id integer primary key autoincrement,
  nombre text not null,
  precio real not null default 0,
  stock integer not null default 0
);

create table if not exists compras (
  id integer primary key autoincrement,
  cliente_id integer not null,
  fecha text not null, -- iso: 'yyyy-mm-dd'
  total real not null default 0,
  foreign key (cliente_id) references clientes(id) on delete cascade
);

create table if not exists detalle_compras (
  id integer primary key autoincrement,
  compra_id integer not null,
  producto_id integer not null,
  cantidad integer not null default 1,
  precio_unitario real not null,
  subtotal real not null,
  foreign key (compra_id) references compras(id) on delete cascade,
  foreign key (producto_id) references productos(id) on delete restrict
);

-- insertar datos de ejemplo
insert into clientes(nombre, direccion, ciudad, telefono) values
('josé martínez','av. central 123','managua','2222-1111'),
('ana gómez','calle real 45','león','3333-2222'),
('carlos ruiz','barrio nuevo 8','masaya','4444-3333');

insert into productos(nombre, precio, stock) values
('lapicero', 0.5, 100),
('cuaderno a4', 1.5, 50),
('calculadora', 20.0, 5),
('impresora', 120.0, 2);

-- ejemplo de compra y detalle
insert into compras(cliente_id, fecha, total) values (1, '2025-10-22', 22.5);
insert into detalle_compras(compra_id, producto_id, cantidad, precio_unitario, subtotal) values
(1, 2, 3, 1.5, 4.5),
(1, 3, 1, 18.0, 18.0);

-- actualizar stock al realizar venta (ejemplo manual; en producción usar triggers o lógica en la app)
update productos set stock = stock - 3 where id = 2;
update productos set stock = stock - 1 where id = 3;

-- selects de ejemplo
-- todos los clientes
select * from clientes;

-- productos con bajo stock
select * from productos where stock <= 5;

-- compras de un cliente (join)
select c.id as compra_id, c.fecha, c.total, cl.nombre
from compras c
join clientes cl on c.cliente_id = cl.id
where cl.nombre = 'josé martínez';

-- buscar productos por rango de precio (between)
select * from productos where precio between 1 and 50;

-- usar in
select * from clientes where ciudad in ('managua','masaya');

-- usar like
select * from clientes where nombre like '%gómez%';

-- update ejemplo
update clientes set telefono = '9999-8888' where id = 2;

-- delete ejemplo
delete from detalle_compras where id = 2;