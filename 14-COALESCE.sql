/*
COALESCE es una función SQL que devuelve el primer valor que no sea NULL de una lista de expresiones.
Su sintaxis es:
COALESCE(valor1, valor2, valor3, ...)
SQL evalúa los valores de izquierda a derecha y devuelve el primero que no sea NULL.
Ejemplos sencillos
SELECT COALESCE(NULL, NULL, 'Hola');
Resultado:
resultado
Hola
Otro ejemplo:
SELECT COALESCE(NULL, 'Sales', 'IT');
Resultado:
resultado
Sales
*/

--Pregunta 1. ¿Qué devuelve esta consulta?
SELECT COALESCE(NULL, NULL, 'IT', 'Sales');
--IT es el primer valor que no es NULL.

--Pregunta 2. ¿Qué devuelve esta consulta?
SELECT COALESCE('HR', 'Sin Departamento');
--HR ya es un valor no NULL, por lo que COALESCE no continúa evaluando.

--Pregunta 3. Si department_name es NULL, ¿qué devuelve esta expresión?
COALESCE(department_name, 'Unknown')
--Al encontrar NULL en el primer argumento, devuelve el segundo.

--Pregunta 4. ¿COALESCE modifica permanentemente el valor NULL de una tabla?
SELECT COALESCE(department_name, 'Unknown') FROM departments;
--COALESCE devuelve un valor calculado; no ejecuta un UPDATE.
