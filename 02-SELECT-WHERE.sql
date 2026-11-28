/*
WHERE filtra las filas de una tabla según una condición. A diferencia de SELECT, que indica qué columnas mostrar, WHERE determina qué registros cumplen el criterio solicitado.
Usaremos esta tabla de ejemplo, employees:
employee_id	employee_name	department	salary
1	Ana	IT	25000
2	Luis	Sales	18000
3	Marta	IT	32000
4	Pedro	HR	20000
5	Laura	Sales	25000
*/

--Ejercicio 1 — Filtro por texto
--Muestra todas las columnas de los empleados que pertenecen al departamento Sales.
SELECT * 
FROM employees
WHERE department = 'Sales';


--Ejercicio 2 — Comparación numérica
--Muestra el nombre y el salario de los empleados que ganan más de 20,000.
SELECT employee_name 
FROM employees
WHERE salary > 20000;



--Ejercicio 3 — Igualdad
--Muestra los nombres de los empleados cuyo salario es exactamente 25000.
SELECT employee_name 
FROM employees
WHERE salary = 25000;


--Ejercicio 4 — Diferencia
--Muestra los nombres de los empleados que no pertenecen al departamento IT.
SELECT employee_name 
FROM employees
WHERE department <> 'IT';



--Ejercicio 5 — Comprensión
--¿Cuál es la diferencia entre estas dos condiciones?
WHERE salary > 20000
WHERE salary >= 20000

--El primero no incluira el valor de 20000, solo valores superiores a 20000; mientras que segundo si y valores superiores
