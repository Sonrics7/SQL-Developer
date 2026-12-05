/*
HAVING

HAVING es una cláusula SQL que permite filtrar los resultados de una agrupación.
Recuerda:
•	WHERE filtra registros individuales antes de agrupar.
•	GROUP BY agrupa registros.
•	HAVING filtra los grupos después de agrupar.

Por ejemplo, imagina que tienes esta tabla employees:
employee_id	employee_name	department	salary
1	Ana	IT	25000
2	Luis	Sales	18000
3	Marta	IT	32000
4	Pedro	HR	20000
5	Laura	Sales	25000

SELECT
    department,
    COUNT(*) AS total_empleados
FROM employees
GROUP BY department
HAVING COUNT(*) > 1;
Resultado:
department	total_empleados
IT	2
Sales	2
*/


--Ejercicio 1 — HAVING + COUNT
--Utilizando employees, escribe una consulta que muestre los departamentos que tienen más de 3 empleados.
SELECT department, COUNT(*)
FROM employees
GROUP BY department
HAVING COUNT(*) > 3;

--Ejercicio 2 — HAVING + SUM
--Escribe una consulta que muestre los departamentos cuya suma total de salarios sea superior a 80,000.
SELECT department, SUM(salary)
FROM employees
GROUP BY department
HAVING SUM(salary) > 80000;


--Ejercicio 3 — HAVING + AVG
--Escribe una consulta que muestre los departamentos cuyo salario promedio sea superior a 25,000.
SELECT department, AVG(salary)
FROM employees
GROUP BY department
HAVING AVG(salary) > 25000;


/*Ejercicio 4 — WHERE + GROUP BY + HAVING
Escribe una consulta que:
1. Considere únicamente empleados con salario superior a 20,000.
2. Agrupe los empleados por departamento.
3. Muestre el salario promedio de cada departamento.
4. Muestre únicamente departamentos cuyo promedio sea superior a 27,000.
*/
SELECT department, AVG(salary)
FROM employees
WHERE salary > 20000
GROUP BY department
HAVING AVG(salary) > 27000;



--Ejercicio 5 — Comprensión
--Explica la diferencia entre estas dos consultas:
--Consulta A:
SELECT department, COUNT(*)
FROM employees
WHERE salary > 20000
GROUP BY department;


--Consulta B:
SELECT department, COUNT(*)
FROM employees
GROUP BY department
HAVING COUNT(*) > 2;
--R= El primero esta haciendo el conteo de miembros por departamento y los esta agrupando por departamento donde el salario sea mayor a 2000, mientras que la segunda esta agrupando por el numero de personas en los departamento pero donde el numero de miembros sea mayor a 2.
