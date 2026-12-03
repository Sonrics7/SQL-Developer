/*
ORDER BY, ordenamiento y límites de resultados
Usaremos nuestra tabla de práctica employees:
employee_id	employee_name	department	salary
1	Ana	IT	25000
2	Luis	Sales	18000
3	Marta	IT	32000
4	Pedro	HR	20000
5	Laura	Sales	25000

Por defecto, ORDER BY ordena de menor a mayor, es decir, en orden ascendente.

LIMIT
En motores como PostgreSQL, MySQL y Databricks SQL puedes utilizar LIMIT para devolver una cantidad máxima de filas.

El estándar SQL también contempla una forma de limitar filas:
SELECT employee_name, salary
FROM employees
ORDER BY salary DESC
FETCH FIRST 3 ROWS ONLY;
*/

--Ejercicio 1 — Orden ascendente
--Escribe una consulta que muestre employee_name y salary, ordenando a todos los empleados del salario más bajo al más alto.
SELECT employee_name, salary
FROM employees
ORDER BY salary;


--Ejercicio 2 — Orden descendente
--Escribe una consulta que muestre todos los empleados de IT, ordenados del salario más alto al más bajo.
SELECT *
FROM employees
WHERE department = 'IT'
ORDER BY salary DESC;



--Ejercicio 3 — Orden múltiple
--Ordena a todos los empleados primero por department en orden ascendente y, dentro de cada departamento, por salary en orden descendente.
SELECT *
FROM employees
ORDER BY department ASC, salary DESC;



--Ejercicio 4 — Limitar resultados
--Escribe una consulta que devuelva los dos empleados con los salarios más altos, mostrando sus nombres y salarios.
SELECT employee_name, salary
FROM employees
ORDER BY salary DESC
LIMIT 2;



--Ejercicio 5 — Comprensión
--¿Qué diferencia existe entre estas dos consultas?
SELECT employee_name, salary
FROM employees
ORDER BY salary DESC
LIMIT 3;


SELECT employee_name, salary
FROM employees
LIMIT 3;

--R= La primera mostrara el nombre y salario de los 3 empleados donde el el salario sea mas alto, mientras que la segunda mostrara los primero 3 pero sin un orden en especifico, quizás como se hayan registrado en la DB.
