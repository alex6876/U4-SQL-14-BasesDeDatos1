# Gestion de Recetas, Pasos, Ingredientes y Resenas en SQL (3FN)

Este repositorio contiene el script **SQL (DDL y DML)** elaborado a partir del proceso de normalizacion (0FN, 1FN, 2FN y 3FN) aplicado a una plataforma culinaria que administra miembros, recetas, pasos de preparacion, ingredientes, cantidades por receta y resenas de usuarios.

## En Que Consiste el Trabajo

El trabajo consiste en transformar el modelo de datos desnormalizado en un esquema relacional en **Tercera Forma Normal (3FN)** e implementarlo en SQL para definir la estructura y manipular los registros del sistema:

- **Definicion de estructura (DDL):** Creacion de la base de datos `recetas_cocina_3fn` y de sus 6 tablas (`Miembros`, `Recetas`, `Pasos`, `Ingredientes`, `Receta_Ingredientes` y `Resenas`), estableciendo claves primarias simples y compuestas, claves foraneas (`FK`), restricciones `UNIQUE` y `NOT NULL`, y reglas `ON UPDATE` y `ON DELETE` para resguardar la integridad referencial.
- **Carga de registros (INSERT):** Insercion de datos iniciales respetando el orden de dependencia entre tablas y las relaciones entre perfiles culinarios, recetas publicadas, secuencia de pasos, catalogo de ingredientes, cantidades requeridas y valoraciones con comentarios.
- **Consultas, filtros y ordenamientos (`SELECT`, `WHERE`, `DISTINCT`, `ORDER BY`):** Recuperacion de registros con seleccion de columnas, alias (`AS`), valores unicos (`DISTINCT`), condiciones logicas (`AND`), busqueda por patrones (`LIKE`), comprobacion de nulos (`IS NOT NULL`) y ordenamiento ascendente (`ASC`) y descendente (`DESC`).
- **Actualizacion y eliminacion de datos (`UPDATE`, `DELETE`):** Modificacion controlada de porciones de recetas y puntuaciones de resenas, y eliminacion puntual de registros en `Resenas` manteniendo la coherencia del modelo.




<img width="363" height="73" alt="14" src="https://github.com/user-attachments/assets/f6c9c67c-82f9-4684-b774-58601c341722" />
