--AND, OR y NOT
/*
Usaremos la tabla employees:
employee_name	department	salary
Ana	IT	25000
Luis	Sales	18000
Marta	IT	32000
Pedro	HR	20000
Laura	Sales	25000
*/

Ejercicio 1 — AND
Muestra el nombre de los empleados que pertenecen a IT y ganan más de 20,000.

SELECT employee_name
FROM employees
WHERE department = 'IT' 
AND salary > 20000;

Ejercicio 2 — OR
Muestra los nombres de los empleados que pertenecen a HR o ganan 25,000.

SELECT employee_name
FROM employees
WHERE department = 'HR' 
OR salary > 25000;


Ejercicio 3 — NOT
Muestra los nombres de los empleados que no pertenecen a Sales.

SELECT employee_name
FROM employees
WHERE NOT department = 'Sales';

Ejercicio 4 — Paréntesis
Muestra a los empleados que pertenecen a IT o Sales, pero que además ganan más de 20,000.
Pista: necesitarás combinar OR, AND y paréntesis.

SELECT employee_name
FROM employees
WHERE department = 'IT' 
OR  (department = 'Sales'
AND salary > 20000);


Ejercicio 5 — Comprensión
¿Cuál es la diferencia entre estas condiciones?
WHERE department = 'IT'
AND salary > 20000
WHERE department = 'IT'
OR salary > 20000

En la primera se deben de cumplir ambas condiciones, mientras la segunda con que cumpla 1 de las 2 condiciones.
