/*
LEFT JOIN


Ejercicio 1 — LEFT JOIN + IS NULL
Recursos Humanos quiere identificar a los empleados que no tienen un departamento registrado.
Requisitos:
- Mostrar employee_id.
- Mostrar employee_name.
- Mostrar department_id.
- Utilizar LEFT JOIN.
- Mostrar únicamente los empleados sin coincidencia en departments.
Pista: utiliza IS NULL en WHERE.
*/

SELECT
e.employee_id,
e.employee_name,
d.department_id
FROM employees AS e
LEFT JOIN departments AS d
ON e.department_id = d.department_id
WHERE d.department_id IS NULL;

/*
Ejercicio 2 — LEFT JOIN + GROUP BY + COUNT
La empresa quiere un reporte de todos sus departamentos y la cantidad de empleados asociados.
Requisitos:
- Mostrar department_name.
- Mostrar cantidad de empleados.
- Mostrar también departamentos que tengan cero empleados.
- Utilizar LEFT JOIN.
- Agrupar por departamento.
- Ordenar por cantidad de empleados de mayor a menor.
Pista importante: utiliza COUNT(e.employee_id), no COUNT(*).
¿Por qué? Porque cuando un departamento no tiene empleados, el LEFT JOIN genera una fila con valores NULL en las columnas de employees. COUNT(*) contaría esa fila, mientras que COUNT(e.employee_id) no la cuenta.
*/

SELECT
d.department_name,
COUNT(e.employee_id)
FROM departments AS d
LEFT JOIN employees AS e
    ON d.department_id = e.department_id
GROUP BY d.department_name
ORDER BY COUNT(e.employee_id) DESC;

/*
Ejercicio 3 — LEFT JOIN + WHERE + GROUP BY + HAVING
La empresa quiere analizar sus departamentos y encontrar aquellos que tienen al menos dos empleados con salario superior a 20,000.
Requisitos:
- Mostrar nombre del departamento.
- Mostrar cantidad de empleados.
- Mostrar suma total de salarios.
- Conservar todos los departamentos durante la relación.
- Considerar únicamente empleados con salario superior a 20,000.
- Mostrar solamente departamentos con al menos dos empleados que cumplan esa condición.
- Ordenar por suma salarial de mayor a menor.
Pista: aquí hay un detalle importante.

Si colocas e.salary > 20000 en el WHERE, puedes eliminar los departamentos que no tengan empleados que cumplan la condición.

Piensa dónde colocar esa condición para conservar el comportamiento del LEFT JOIN.
*/

SELECT 
d.department_name,
COUNT(e.employee_id),
SUM(e.salary)
FROM departments AS d
LEFT JOIN employees AS e
ON d.department_id = e.department_id
AND e.salary > 20000
GROUP BY d.department_name
HAVING COUNT(e.employee_id) >= 2
ORDER BY SUM(e.salary) DESC;