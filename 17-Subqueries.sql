/*
Una subquery es una consulta SQL que se encuentra dentro de otra consulta SQL.
En otras palabras, ejecutamos una consulta dentro de otra para utilizar su resultado como parte de la consulta principal.
Se utilizan para:
•	Comparar valores contra resultados de otra consulta.
•	Encontrar registros que cumplen condiciones específicas.
•	Buscar empleados cuyo salario supera el promedio.
•	Identificar clientes que tienen órdenes.
•	Obtener información de varias tablas sin necesariamente utilizar JOIN.
*/

--La empresa quiere identificar a los empleados cuyo salario es superior al promedio de todos los empleados.
--Primero, calculamos el promedio:
SELECT AVG(salary)
FROM employees;

/*Resultado:
26,857.14
Ahora utilizamos esa consulta dentro de otra:
*/

SELECT
    employee_name,
    salary
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
);