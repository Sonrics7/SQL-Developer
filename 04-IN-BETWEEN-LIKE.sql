/*
IN: IN permite comprobar si un valor coincide con cualquiera de los valores de una lista.
employee_name	department	salary
Ana	IT	25000
Luis	Sales	18000
Marta	IT	32000
Pedro	HR	20000
Laura	Sales	25000


BETWEEN: BETWEEN permite filtrar valores dentro de un rango, incluyendo ambos extremos.

LIKE: LIKE permite buscar patrones en columnas de texto.
*/

--Ejercicio 1 — IN
--Muestra los nombres de los empleados que pertenecen a IT o HR. Utiliza IN.
SELECT employee_name
FROM employees
WHERE department IN ('IT','HR');


--Ejercicio 2 — BETWEEN
--Muestra los nombres y salarios de los empleados que ganan entre 20,000 y 25,000, incluidos ambos extremos.
SELECT employee_name, salary
FROM employees
WHERE salary BETWEEN 20000 AND 25000;



--Ejercicio 3 — LIKE
--Muestra los nombres de los empleados cuyos nombres comienzan con la letra M.
SELECT employee_name
FROM employees
WHERE employee_name LIKE 'M%';


--Ejercicio 4 — LIKE y %
--Muestra los nombres de los empleados cuyos nombres terminan con la letra a.
SELECT employee_name
FROM employees
WHERE employee_name LIKE '%a';


--Ejercicio 5 — Comprensión
--Explica la diferencia entre estas condiciones:
WHERE salary BETWEEN 20000 AND 25000
WHERE salary > 20000 AND salary < 25000
--R= La primera incluira el 20000 y 25000, y la segunda solo lo que este dentro del rango pero no sus extremos.