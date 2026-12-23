# Centro de acopio de alimentos: base de datos en MySQL

Base de datos relacional para organizar las donaciones de un centro de acopio: un donante publica una oferta, una fundación la reserva y luego la recoge.

Proyecto académico de la asignatura Bases de Datos, Universidad de La Guajira (2026). El centro de acopio y todos los datos son ficticios.

## Modelo

```mermaid
erDiagram
    Donante ||--o{ Oferta : publica
    Oferta ||--o{ Alimento : cataloga
    Categoria ||--o{ Alimento : clasifica
    Fundacion ||--o{ Reserva : gestiona
    Oferta ||--o| Reserva : genera
```

| Tabla | Qué guarda |
|---|---|
| Donante | Quien publica ofertas de alimentos |
| Fundacion | Entidad que reserva y recoge |
| Categoria | Tipo de alimento |
| Oferta | Publicación de un donante, con fecha de vencimiento |
| Alimento | Producto incluido en una oferta |
| Reserva | Oferta apartada por una fundación |

## Decisiones de diseño

- **Tercera forma normal:** la categoría tiene su propia tabla, para no repetir su nombre en cada alimento.
- **Relación uno a uno:** `codigo_ofer_re` es `unique`, así una oferta no se reserva dos veces.
- **Teléfonos como texto:** no se hacen operaciones con ellos y así se conservan ceros y signos.
- **`fecha_recogida_re` permite `null`:** queda vacía hasta que la fundación recoge.

## Cómo ejecutarlo

En MySQL Workbench, abre y ejecuta los archivos en este orden:

1. `schema.sql` crea la base y las tablas. **Borra la base `Fundacion` si ya existe.**
2. `datos.sql` inserta los datos de ejemplo.
3. `consultas.sql` contiene ocho consultas con `join`, `group by` y `left join`.

## Autores

- Felipe Andrés Díaz Crespo ([UnderDog-szn](https://github.com/UnderDog-szn))
- Sainner Solano
