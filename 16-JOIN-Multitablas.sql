/*
1. ¿Qué significa relacionar tres o más tablas?
En SQL no estás limitado a relacionar únicamente dos tablas. Puedes conectar tantas tablas como necesites, siempre que existan relaciones lógicas entre ellas.

Ejercicio 1 — INNER JOIN de tres tablas
La empresa quiere consultar dónde trabaja cada empleado.
Requisitos:
•	Mostrar employee_name.
•	Mostrar department_name.
•	Mostrar location_name.
•	Relacionar las tres tablas.
•	Utilizar INNER JOIN.
•	Utilizar alias.
Pista: necesitarás dos JOIN y dos condiciones ON.
*/
SELECT
e.employee_name AS nombre_empleado,
d.department_name AS nombre_departamento,
l.location_name AS nombre_localizacion
FROM employees AS e
INNER JOIN departments AS d
ON e.department_id = d.department_id
INNER JOIN locations AS l
ON d.location_id = l.location_id;
/*
Ejercicio 2 — Tres tablas + WHERE + ORDER BY
La dirección quiere consultar los empleados que trabajan en Guadalajara o Monterrey.
Requisitos:
•	Mostrar employee_name.
•	Mostrar department_name.
•	Mostrar location_name.
•	Mostrar salary.
•	Relacionar las tres tablas.
•	Filtrar las ubicaciones Guadalajara y Monterrey.
•	Ordenar por salario de mayor a menor.
Pista: utiliza IN.
*/
SELECT
e.employee_name AS nombre_empleado,
d.department_name AS nombre_departamento,
l.location_name AS nombre_localizacion,
e.salary AS salario
FROM employees AS e
INNER JOIN departments AS d
ON e.department_id = d.department_id
INNER JOIN locations AS l
ON d.location_id = l.location_id
WHERE l.location_name IN ('Guadalajara','Monterrey')
ORDER BY e.salary DESC;

/*
Ejercicio 3 — Tres tablas + GROUP BY + HAVING + ORDER BY
La dirección quiere conocer cuánto dinero paga en salarios cada ubicación.
Requisitos:
•	Mostrar location_name.
•	Mostrar cantidad de empleados.
•	Mostrar suma total de salarios.
•	Relacionar employees, departments y locations.
•	Utilizar INNER JOIN.
•	Utilizar GROUP BY.
•	Mostrar únicamente ubicaciones cuya suma salarial supere $40,000.
•	Ordenar por suma salarial de mayor a menor.
Pista: necesitarás dos JOIN, COUNT, SUM y HAVING.
*/
SELECT
l.location_name AS nombre_localizacion,
COUNT(e.employee_id) AS cantidad_empleados,
SUM(e.salary) AS suma_salario
FROM employees AS e
INNER JOIN departments AS d
ON e.department_id = d.department_id
INNER JOIN locations AS l
ON d.location_id = l.location_id
GROUP BY l.location_id, l.location_name
HAVING suma_salario > 40000
ORDER BY suma_salario DESC;