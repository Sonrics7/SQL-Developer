/*
Ejercicio 1 — Agregaciones múltiples
Escribe una consulta que muestre por departamento:
- Cantidad de empleados.
- Salario mínimo.
- Salario máximo.
- Salario promedio.
*/
SELECT department, 
COUNT(*) AS cantidad_empleados, 
MIN(salary) AS salario_minimo, 
MAX(salary) AS salario_maximo, 
AVG(salary) AS salario_promedio
FROM employees
GROUP BY department;

/*
Ejercicio 2 — WHERE + GROUP BY + ORDER BY
Escribe una consulta que:
1. Considere empleados con salario superior a 25,000.
2. Agrupe por departamento.
3. Calcule la suma de salarios.
4. Ordene los departamentos de mayor a menor suma salarial.
*/
SELECT department, 
SUM(salary) AS suma_salarios 
FROM employees
WHERE salary > 25000
GROUP BY department
ORDER BY suma_salarios DESC;

/*
Ejercicio 3 — WHERE + GROUP BY + HAVING
Escribe una consulta que:
1. Considere empleados con salario superior a 20,000.
2. Agrupe por departamento.
3. Calcule el salario promedio.
4. Muestre solamente departamentos cuyo promedio sea superior a 30,000.
*/
SELECT department, 
AVG(salary) AS promedio_salarios 
FROM employees
WHERE salary > 20000
GROUP BY department
HAVING AVG(salary) > 30000;

/*
Ejercicio 4 — Consulta completa
Escribe una consulta que muestre:
- Departamento.
- Cantidad de empleados.
- Suma total de salarios.
- Salario promedio.
Condiciones:
1. Considerar empleados con salario superior a 18,000.
2. Agrupar por departamento.
3. Mostrar departamentos con al menos 2 empleados.
4. Ordenar por suma total de salarios de mayor a menor.
*/
SELECT department, 
COUNT(*) AS cantidad_empleados,
SUM(salary) AS suma_salarios,
AVG(salary) AS promedio_salarios 
FROM employees
WHERE salary > 18000
GROUP BY department
HAVING COUNT(*) >= 2
ORDER BY suma_salarios DESC;



--Ejercicio 5 — Comprensión
--Explica por qué esta consulta es incorrecta y cómo la corregirías:
SELECT
    department,
    SUM(salary) AS total_salarios
FROM employees
WHERE SUM(salary) > 50000
GROUP BY department;

--R= Esta incorrecta porque el filtro del grupo lo esta haciendo en el where y debe estar en el having
SELECT
    department,
    SUM(salary) AS total_salarios
FROM employees
GROUP BY department
HAVING SUM(salary) > 50000;