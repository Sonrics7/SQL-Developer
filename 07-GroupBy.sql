/*
GROUP BY permite agrupar filas que tienen valores iguales en una o varias columnas.
Por ejemplo, imagina que tenemos nuestra tabla employees:
employee_id	employee_name	department	salary
1	Ana	IT	25000
2	Luis	Sales	18000
3	Marta	IT	32000
4	Pedro	HR	20000
5	Laura	Sales	25000

SELECT department, COUNT(*) AS total_empleados
FROM employees
GROUP BY department;

Regla:
Toda columna que aparezca en el SELECT y no esté dentro de una función de agregación normalmente debe incluirse en el GROUP BY.
*/

--Ejercicio 1 — COUNT + GROUP BY
--Utilizando employees, escribe una consulta que muestre cada departamento y la cantidad de empleados que tiene.
SELECT department, count(*) AS cantidad_empleados
FROM employees
GROUP BY department;

--Ejercicio 2 — SUM + GROUP BY
--Escribe una consulta que muestre cada departamento y la suma total de sus salarios.
SELECT department, SUM(salary) AS total_salarios
FROM employees
GROUP BY department;


--Ejercicio 3 — AVG + GROUP BY
--Calcula el salario promedio de cada departamento y muestra el resultado del mayor promedio al menor.
SELECT department, AVG(salary) AS promedio_salarios
FROM employees
GROUP BY department
ORDER BY AVG(salary) DESC;


--Ejercicio 4 — GROUP BY múltiple
--Utilizando la tabla que contiene department, job_title y salary, escribe una consulta que cuente cuántos empleados existen por cada combinación de departamento y puesto.
SELECT department, job_title, COUNT(*) AS total_empleados
FROM employees
GROUP BY department
ORDER BY deparment, job_title;

--Ejercicio 5 — Comprensión
--Explica por qué esta consulta puede generar un error:
SELECT department, employee_name, COUNT(*)
FROM employees
GROUP BY department;
--¿Qué tendrías que modificar para que sea válida?
--R= Da error porque employee_name no es un campo que se puedan agrupar porque son nombres y pueden ser muchísimos registros, por lo tanto para que funcionara quitaría ese campo en el SELECT
