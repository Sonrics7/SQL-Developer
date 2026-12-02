/*
COUNT · SUM · AVG · MIN · MAX
Objetivo: calcular cantidades, totales, promedios, mínimos y máximos directamente desde SQL.
employee_id	employee_name	department	salary
1	Ana	IT	25000
2	Luis	Sales	18000
3	Marta	IT	32000
4	Pedro	HR	20000
5	Laura	Sales	25000
*/

--Ejercicio 1 — COUNT
--Escribe una consulta que cuente todos los empleados de la tabla.
SELECT COUNT(*)
FROM employees;

--Ejercicio 2 — SUM
--Calcula la suma total de los salarios.
SELECT SUM(salary)
FROM employees;

--Ejercicio 3 — AVG
--Calcula el salario promedio de los empleados del departamento IT.
SELECT AVG(salary)
FROM employees
WHERE department = 'IT';

--Ejercicio 4 — MIN y MAX
--Devuelve el salario más bajo y el más alto de la tabla.
SELECT MIN(salary) AS salario_bajo,
MAX(salary) AS salario_alto
FROM employees;

--Ejercicio 5 — Comprensión
--¿Cuál es la diferencia entre estas dos expresiones?
COUNT(*)
COUNT(department)
--R= La primera contara todos los registros, mientras que la segunda contara los valores no nulos.