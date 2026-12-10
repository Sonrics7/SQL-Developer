/*
FULL OUTER JOIN devuelve:
•	Todas las filas que coinciden entre ambas tablas.
•	Todas las filas de la tabla izquierda, aunque no tengan coincidencia.
•	Todas las filas de la tabla derecha, aunque no tengan coincidencia.
En otras palabras, conserva los registros de ambas tablas.
Representación visual
Todas las coincidencias y todos los registros sin coincidencia.


Ejercicio 1 — FULL OUTER JOIN básico
La empresa quiere obtener un reporte que muestre todos los empleados y todos los departamentos, independientemente de que exista una relación entre ellos.
Requisitos:
- Mostrar employee_id.
- Mostrar employee_name.
- Mostrar department_id.
- Mostrar department_name.
- Utilizar FULL OUTER JOIN.
*/

SELECT
e.employee_id,
e.employee_name,
d.department_id,
d.department_name
FROM employees AS e
FULL OUTER JOIN departments AS d
ON e.department_id = d.department_id;

/*
Ejercicio 2 — FULL OUTER JOIN + IS NULL
El equipo de auditoría quiere identificar todos los registros que no tienen coincidencia entre empleados y departamentos.
Requisitos:
- Mostrar employee_name.
- Mostrar department_name.
- Mostrar los empleados que no tienen un departamento coincidente.
- Mostrar los departamentos que no tienen empleados.
- Utilizar FULL OUTER JOIN.
- Utilizar IS NULL en WHERE.
Pista: necesitas identificar los registros donde no existe coincidencia en cualquiera de los dos lados.
*/
SELECT
e.employee_name,
d.department_name
FROM employees AS e
FULL OUTER JOIN departments AS d
ON e.department_id = d.department_id
WHERE e.department_id IS NULL 
OR d.department_id IS NULL;
/*
Ejercicio 3 — FULL OUTER JOIN + GROUP BY + COUNT
La empresa quiere un reporte de todos los departamentos y empleados relacionados, incluyendo los registros sin coincidencia.
Requisitos:
- Mostrar department_name.
- Mostrar cantidad de empleados.
- Mostrar también departamentos sin empleados.
- Utilizar FULL OUTER JOIN.
- Utilizar GROUP BY.
- Utilizar COUNT(e.employee_id).
- Ordenar de mayor a menor cantidad de empleados.
Pista: recuerda que FULL OUTER JOIN puede generar registros sin departamento y también registros sin empleado. Piensa qué ocurre con los registros de Laura, cuyo departamento 40 no existe.
*/
SELECT 
    COALESCE(d.department_name, 'Sin Departamento') AS department_name,
    COUNT(e.employee_id) AS cantidad_empleados
FROM employees AS e
FULL OUTER JOIN departments AS d 
    ON e.department_id = d.department_id
GROUP BY COALESCE(d.department_name, 'Sin Departamento')
ORDER BY 
    cantidad_empleados DESC;