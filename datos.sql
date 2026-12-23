-- Datos de ejemplo ficticios. Se insertan primero las tablas padre.
use Fundacion;

insert into Donante(nombre_do, telefono_do, correo_do, tipo_do, direccion_do)
values('Ana Pérez', '3000000001', 'ana@example.com', 'Anonimo', 'Carrera 1 # 1-01'),
      ('Felix Daza', '3000000002', 'felix@example.com', 'Persona', 'Carrera 2 # 2-02'),
      ('Omar Medina', '3000000003', 'omar@example.com', 'Anonimo', 'Carrera 3 # 3-03');

insert into Fundacion(nombre_fu, direccion_fu, telefono_fu, responsable_fu, correo_fu)
values('Los Milagros', 'Calle 1 # 1-01', '3000000011', 'Ramiro Choles', 'milagros@example.com'),
      ('Manos Abiertas', 'Calle 2 # 2-02', '3000000012', 'Rosa Perez', 'manos@example.com'),
      ('Unidos Todos', 'Calle 3 # 3-03', '3000000013', 'Camilo Vargas', 'unidos@example.com');

insert into Categoria(nombre_cat)
values('Granos'), ('Lácteos'), ('Especias');

-- La oferta 4 queda sin reserva, para probar la consulta 8
insert into Oferta(fechapub_of, fechavenc_of, codigo_do_of)
values('2026-05-14', '2026-05-28', 1),
      ('2026-01-15', '2026-01-30', 2),
      ('2026-02-13', '2026-02-26', 3),
      ('2026-06-01', '2026-06-15', 1);

insert into Alimento(nombre_al, unidadmedida_al, codigo_cat_al, codigo_of_al)
values('Arroz', 'Kg', 1, 1),
      ('Leche', 'Lt', 2, 2),
      ('Oregano', 'Kg', 3, 3);

insert into Reserva(fecha_re, fecha_recogida_re, estado_re, codigo_fund_re, codigo_ofer_re)
values('2026-05-16', '2026-05-18', 'Recogida', 1, 1),
      ('2026-01-15', null, 'Pendiente', 2, 2),
      ('2026-02-13', '2026-02-26', 'Recogida', 3, 3);
