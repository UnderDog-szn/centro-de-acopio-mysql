use Fundacion;

-- 1. ¿Qué ofertas vencen primero?
select codigo_of, fechapub_of, fechavenc_of
from Oferta
order by fechavenc_of asc;

-- 2. ¿Cuántas reservas hay en cada estado?
select estado_re, count(*) as total_reservas
from Reserva
group by estado_re
order by total_reservas desc;

-- 3. ¿Qué reservas siguen pendientes de recoger?
select codigo_re, fecha_re, codigo_fund_re, codigo_ofer_re
from Reserva
where estado_re = 'Pendiente'
order by fecha_re asc;

-- 4. ¿Cuántos alimentos hay por unidad de medida?
select unidadmedida_al, count(*) as total_alimentos
from Alimento
group by unidadmedida_al
order by total_alimentos desc;

-- 5. ¿Qué alimento ofrece cada donante y de qué categoría es?
select a.nombre_al, c.nombre_cat, d.nombre_do
from Alimento a
inner join Categoria c on c.codigo_cat = a.codigo_cat_al
inner join Oferta o on o.codigo_of = a.codigo_of_al
inner join Donante d on d.codigo_do = o.codigo_do_of;

-- 6. ¿Qué fundación tiene reservas pendientes y de qué donante es la oferta?
select r.codigo_re, f.nombre_fu, d.nombre_do, r.fecha_re
from Reserva r
inner join Fundacion f on f.codigo_fu = r.codigo_fund_re
inner join Oferta o on o.codigo_of = r.codigo_ofer_re
inner join Donante d on d.codigo_do = o.codigo_do_of
where r.estado_re = 'Pendiente';

-- 7. ¿Cuántas reservas ha hecho cada fundación?
-- count(r.codigo_re) y no count(*), para que una fundación sin reservas dé 0
select f.nombre_fu, count(r.codigo_re) as total_reservas
from Fundacion f
left join Reserva r on r.codigo_fund_re = f.codigo_fu
group by f.codigo_fu, f.nombre_fu;

-- 8. ¿Qué ofertas no tienen reserva todavía?
select o.codigo_of, o.fechavenc_of
from Oferta o
left join Reserva r on r.codigo_ofer_re = o.codigo_of
where r.codigo_re is null;
