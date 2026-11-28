/*SELECT básico
employee_id	employee_name	department	salary
1	Ana	IT	25000
2	Luis	Sales	18000
3	Marta	IT	32000
4	Pedro	HR	20000
*/

--Ejercicio 1 — Todas las columnas
--Escribe una consulta que muestre todas las columnas de employees.
SELECT * FROM employees;

--Ejercicio 2 — Columnas específicas
--Muestra únicamente employee_name y department.
SELECT employee_name, deparment
FROM employees;

--Ejercicio 3 — Alias
--Muestra employee_name como nombre_empleado y salary como sueldo.
SELECT employee_name AS nombre_empleado, salary AS sueldo
FROM employees;

--Ejercicio 4 — Valores únicos
--Muestra los departamentos sin duplicados.
SELECT DISTINCT deparment
FROM employees;

--Ejercicio 5 — Comprensión
--¿Qué diferencia existe entre estas consultas?
SELECT department
FROM employees;
SELECT DISTINCT department
FROM employees;
--R= La primer sentencia mostrara todos los deparmentos aunque esten repetidos, y en la segunda solo muestra los departamentos pero sin duplicarlos.