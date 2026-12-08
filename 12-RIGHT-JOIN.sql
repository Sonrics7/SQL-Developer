/*
RIGHT JOIN devuelve:
•	Todas las filas de la tabla que está a la derecha del JOIN.
•	Las coincidencias de la tabla izquierda.
•	Si no existe coincidencia, las columnas de la tabla izquierda tendrán valores NULL.
La diferencia principal es qué tabla conserva todos sus registros.
LEFT JOIN
Conserva toda A
RIGHT JOIN
Conserva toda B


Ejercicio 1 — RIGHT JOIN básico
La empresa quiere consultar todos sus departamentos y los empleados asociados.
Requisitos:
- Mostrar department_name.
- Mostrar employee_name.
- Mostrar employee_id.
- Utilizar RIGHT JOIN.
- Mostrar todos los departamentos, incluso los que no tengan empleados.
*/

SELECT
d.department_name,
e.employee_name,
e.employee_id
FROM employees AS e
RIGHT JOIN departments AS d
ON e.department_id = d.department_id;

/*
Ejercicio 2 — RIGHT JOIN + IS NULL
Recursos Humanos quiere identificar los departamentos que actualmente no tienen empleados.
Requisitos:
- Mostrar department_id.
- Mostrar department_name.
- Utilizar RIGHT JOIN.
- Mostrar únicamente departamentos sin empleados.
Pista: utiliza IS NULL en WHERE.
*/

SELECT
e.department_id,
d.department_name
FROM employees AS e
RIGHT JOIN departments AS d
ON e.department_id = d.department_id
WHERE e.department_id IS NULL;

/*
Ejercicio 3 — RIGHT JOIN + GROUP BY + COUNT + HAVING
La empresa quiere conocer los departamentos que tienen al menos dos empleados.
Requisitos:
- Mostrar department_name.
- Mostrar cantidad de empleados.
- Utilizar RIGHT JOIN.
- Utilizar GROUP BY.
- Utilizar COUNT(employee_id).
- Utilizar HAVING para mostrar únicamente departamentos con dos o más empleados.
- Ordenar por cantidad de empleados de mayor a menor.
Pista: recuerda qué tabla debe conservar todos sus registros y por qué usamos COUNT(e.employee_id).
*/

SELECT
d.department_name,
COUNT(e.employee_id) AS cantidad_empleados,
FROM employees AS e
RIGHT JOIN departments AS d
ON e.department_id = d.department_id
GROUP BY d.department_name
HAVING COUNT(e.employee_id) >= 2
ORDER BY cantidad_empleados DESC;