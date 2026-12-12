/*
Orden de ejecución lógico
Este orden es fundamental para entender cómo SQL procesa una consulta:
1.	FROM
Identifica las tablas de origen.
2.	JOIN / ON
Relaciona las tablas.
3.	WHERE
Filtra las filas.
4.	GROUP BY
Agrupa los registros.
5.	HAVING
Filtra los grupos.
6.	SELECT
Calcula y devuelve las columnas solicitadas.
7.	ORDER BY
Ordena el resultado final.


Ejercicio 1 — INNER JOIN + WHERE + ORDER BY
El departamento de Recursos Humanos quiere consultar los empleados que pertenecen a IT y Sales, ordenados por salario de mayor a menor.
Requisitos:
•	Mostrar employee_name.
•	Mostrar department_name.
•	Mostrar salary.
•	Utilizar INNER JOIN.
•	Utilizar WHERE para filtrar IT y Sales.
•	Utilizar ORDER BY de mayor a menor salario.
Pista: puedes utilizar IN.
*/
SELECT
e.employee_name,
d.department_name,
e.salary
FROM employees AS e
INNER JOIN departments AS d
ON e.department_id = d.department_id
WHERE d.department_name IN ('IT','Sales')
ORDER BY e.salary DESC;

/*
Ejercicio 2 — INNER JOIN + GROUP BY + HAVING + ORDER BY
La dirección quiere identificar los departamentos que cumplen las siguientes condiciones:
•	Tienen al menos dos empleados.
•	Su suma salarial supera los $45,000.
Requisitos:
•	Mostrar department_name.
•	Mostrar cantidad de empleados.
•	Mostrar suma de salarios.
•	Utilizar INNER JOIN.
•	Utilizar GROUP BY.
•	Utilizar HAVING con ambas condiciones.
•	Ordenar por suma salarial de mayor a menor.
Pista: necesitarás COUNT() y SUM() dentro de HAVING.
*/

SELECT
d.department_name,
COUNT(e.employee_id) AS cantidad_empleado,
SUM(e.salary) AS suma_salarios
FROM employees AS e
INNER JOIN departments AS d
ON e.department_id = d.department_id
GROUP BY d.department_name
HAVING COUNT(e.employee_id) >= 2 
AND SUM(e.salary) > 45000
ORDER BY suma_salarios DESC;

/*
Ejercicio 3 — LEFT JOIN + WHERE en ON + GROUP BY + HAVING
La empresa quiere generar un reporte de departamentos considerando únicamente empleados cuyo salario sea superior a $20,000.
Requisitos:
•	Mostrar department_name.
•	Mostrar cantidad de empleados.
•	Mostrar suma salarial.
•	Utilizar LEFT JOIN.
•	Conservar todos los departamentos durante la relación.
•	Considerar únicamente empleados con salario superior a $20,000.
•	Mostrar departamentos que tengan al menos un empleado que cumpla esa condición.
•	Ordenar por suma salarial de mayor a menor.
Pista importante: recuerda lo que aprendiste en LEFT JOIN. ¿Dónde colocarías e.salary > 20000 para no eliminar departamentos durante la relación?
*/

SELECT
    d.department_name,
    COUNT(e.employee_id) AS cantidad_empleado,
    SUM(e.salary) AS suma_salarios
FROM departments AS d
LEFT JOIN employees AS e
    ON e.department_id = d.department_id
    AND e.salary > 20000
GROUP BY d.department_name
HAVING COUNT(e.employee_id) >= 1
ORDER BY suma_salarios DESC;