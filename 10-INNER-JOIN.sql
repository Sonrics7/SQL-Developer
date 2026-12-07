/*
1. ¿Qué es un JOIN?
Un JOIN permite combinar registros de dos o más tablas utilizando una columna relacionada.
Imagina que tenemos dos tablas:
Tabla: employees
employee_id	employee_name	department_id
1	Ana	10
2	Luis	20
3	Marta	10
4	Pedro	30
5	Laura	40
Tabla: departments
department_id	department_name
10	IT
20	Sales
30	HR
50	Finance
Observa que ambas tablas tienen una columna llamada department_id.
Esta columna permite relacionarlas.
2. ¿Qué hace INNER JOIN?
INNER JOIN devuelve únicamente los registros que tienen coincidencia en ambas tablas.
*/

/*
Ejercicio 1 — JOIN básico
Escribe una consulta que muestre:
- Nombre del empleado.
- Nombre del departamento.
Utiliza INNER JOIN y relaciona ambas tablas mediante department_id.
*/

SELECT 
employees.employee_name AS 'Nombre del empleado',
departments.department_name AS 'Nombre del departamento'
FROM employees
INNER JOIN departments
ON employees.department_id = departments.department_id;

/*
Ejercicio 2 — Alias
Escribe la misma consulta anterior, pero utilizando:
- e como alias de employees.
- d como alias de departments.
*/

SELECT 
e.employee_name AS 'Nombre del empleado',
d.department_name AS 'Nombre del departamento'
FROM employees AS e
INNER JOIN departments AS d
ON e.department_id = d.department_id;

/*
Ejercicio 3 — JOIN + WHERE
Escribe una consulta que muestre:
- Nombre del empleado.
- Nombre del departamento.
Pero solamente debe mostrar empleados del departamento IT.
*/

SELECT 
e.employee_name AS 'Nombre del empleado',
d.department_name AS 'Nombre del departamento'
FROM employees AS e
INNER JOIN departments AS d
ON e.department_id = d.department_id
WHERE d.department_name = 'IT';

/*
Ejercicio 4 — JOIN + GROUP BY
Escribe una consulta que muestre:
- Nombre del departamento.
- Cantidad de empleados por departamento.
Utiliza COUNT() y GROUP BY.
*/

SELECT 
d.department_name AS 'Nombre del departamento',
COUNT(*) AS 'Cantidad de empleados por departamento'
FROM employees AS e
INNER JOIN departments AS d
ON e.department_id = d.department_id
GROUP BY d.department_name;

/*Ejercicio 5 — Comprensión
Tenemos estas tablas:

employees
employee_id	employee_name	department_id
1	Ana	10
2	Luis	20
3	Marta	10
4	Pedro	30
5	Laura	40

departments
department_id	department_name
10	IT
20	Sales
30	HR
50	Finance

Responde:
1. ¿Cuántos registros devolverá un INNER JOIN entre estas tablas?
2. ¿Por qué Laura no aparece?
3. ¿Por qué Finance no aparece?
4. ¿Qué función cumple ON?

R1= 4, el d Ana, Luis, Marta y Pedro
R2= Porque tiene el departament_id 40 y y ese department_id no esta en la tabla de departments.
R3= Porque su department_id que es 50 no esta en la tabla de employees.
R4= El ON es la columna en comun que tienen ambas tablas, como PK y FK. */