use employees;

-- Sección 1: Consultas de Agregación y Agrupación (Conceptos Fundamentales) --

-- Ejercicio 1: Conteo General: ¿Cuántos empleados hay en total en la base de datos? --
select count(emp_no) as Empleados_totales from employees;
-- Ejercicio 2: Salarios Extremos: ¿Cuál es el salario más alto y el salario más bajo que se ha pagado en la historia de la empresa? --
select max(salary) as Salario_mas_alto, min(salary) as Salarios_mas_bajo from salaries;
-- Ejercicio 3: Promedio Salarial: ¿Cuál es el salario promedio de todos los empleados? --
select avg(salary) as Promedio_salarios from salaries;
-- Ejercicio 4: Agrupación por Género: Genera un reporte que muestre cuántos empleados hay de cada género (M y F) --
select gender, count(gender) from employees group by gender;
-- Ejercicio 5: Conteo de Cargos: ¿Cuántos empleados han ostentado cada cargo (title) a lo largo del tiempo? Ordena los resultados del cargo más común al menos común. --
select title,count(emp_no) as conteo from titles group by title order by conteo desc;
-- Ejercicio 6: Filtro de Grupos con HAVING: Muestra los cargos que han sido ocupados por más de 75,000 personas --
select title, count(emp_no) from titles group by title having count(emp_no) > 75000; 
-- Ejercicio 7: Agrupación Múltiple: ¿Cuántos empleados masculinos y femeninos hay por cada cargo? --
select title, gender, count(titles.emp_no) from titles inner join employees on employees.emp_no = titles.emp_no group by title,gender;

-- Sección 2: JOINs y Combinación de Múltiples Tablas --

-- Ejercicio 8: Nombres de Departamentos: Muestra una lista de todos los empleados (emp_no,first_name) junto al nombre del departamento en el que trabajan actualmente.--
select employees.emp_no,first_name,dept_name from employees left join dept_emp on employees.emp_no = dept_emp.emp_no left join departments on dept_emp.dept_no = departments.dept_no;
-- Ejercicio 9: Empleados de un Departamento Específico: Obtén el nombre y apellido de todos los empleados que trabajan en el departamento de "Marketing". --
select first_name as Nombre,last_name as Apellido,dept_name as Departamento from employees inner join dept_emp on employees.emp_no = dept_emp.emp_no inner join departments on dept_emp.dept_no = departments.dept_no where dept_name = 'Marketing';
-- Ejercicio 10: Gerentes Actuales: Genera una lista de los gerentes de departamento(managers) actuales, mostrando su número de empleado, nombre completo y el nombre del departamento que dirigen. --
select employees.emp_no as Id, concat(first_name,' ',last_name) as Nombre_completo, dept_name from employees inner join dept_manager on employees.emp_no = dept_manager.emp_no inner join departments on dept_manager.dept_no = departments.dept_no;
-- Ejercicio 11: Salario por Departamento: Calcula el salario promedio actual para cada departamento. El reporte debe mostrar el nombre del departamento y su salario promedio. --
select avg(salary), dept_name from salaries inner join dept_emp on salaries.emp_no = dept_emp.emp_no inner join departments on dept_emp.dept_no = departments.dept_no group by dept_name;
-- Ejercicio 12: Historial de Cargos de un Empleado: Muestra todos los cargos que ha tenido el empleado número 10006, junto con las fechas de inicio y fin de cada cargo --
select employees.emp_no,title,from_date,to_date from employees inner join titles on employees.emp_no = titles.emp_no where employees.emp_no = 10006; 
-- Ejercicio 13:  Departamentos sin Empleados (LEFT JOIN): ¿Hay algún departamento que no tenga empleados asignados? (Esta consulta teórica te ayudará a entender LEFT JOIN). --
select dept_name as Departamento, count(employees.emp_no) as Empleados_Asignados from departments left join dept_emp on departments.dept_no = dept_emp.dept_no left join employees on employees.emp_no = dept_emp.emp_no group by dept_name;
-- Ejercicio 14: Salario Actual del Empleado: Obtén el nombre, apellido y el salario actual de todos los empleados --
select employees.emp_no,first_name,last_name,salary from employees inner join salaries on employees.emp_no = salaries.emp_no group by employees.emp_no;

-- Sección 3: Subconsultas (Consultas Anidadas) --

-- Ejercicio 15: Salarios por Encima del Promedio: Encuentra a todos los empleados cuyo salario actual es mayor que el salario promedio de toda la empresa. --
select employees.emp_no as Id,first_name as Nombre,last_name as Apellido,salary as Salario_actual,(select avg(salary) from salaries) as Salario_promedio from employees inner join salaries on employees.emp_no = salaries.emp_no where salary > (select avg(salary) from salaries) and to_date = '9999-01-01';
-- Ejercicio 16: Nombres de los Gerentes: Usando una subconsulta con IN, muestra el nombre y apellido de todas las personas que son o han sido gerentes de un departamento. --
select first_name,last_name,title from employees inner join titles on employees.emp_no = titles.emp_no inner join dept_manager on employees.emp_no = dept_manager.emp_no where dept_manager.to_date = '9999-01-01' and title = "Manager"; 
-- Ejercicio 17: Empleados que no son Gerentes: Encuentra a todos los empleados que nunca han sido gerentes de un departamento, usando NOT IN. --
select distinct first_name,last_name,title from employees join titles on employees.emp_no = titles.emp_no where employees.emp_no not in (select emp_no from dept_manager);
-- Ejercicio 18: Último Empleado Contratado: ¿Quién es el último empleado que fue contratado? Muestra su nombre completo y fecha de contratación. --
select first_name,last_name,hire_date from employees where hire_date = (select max(hire_date) from employees);
-- Ejercicio 19: Jefes del Departamento de "Development": Obtén los nombres de todos los gerentes que han dirigido el departamento de "Development". --
select first_name from employees inner join dept_manager on employees.emp_no = dept_manager.emp_no inner join departments on dept_manager.dept_no = departments.dept_no where dept_name = "Development";
-- Ejercicio 20: Empleados con el Salario Máximo: Encuentra al empleado (o empleados) que tiene el salario más alto registrado en la tabla de salarios. --
select first_name,salary from employees inner join salaries on employees.emp_no = salaries.emp_no where salary = (select max(salary) from salaries);

-- Sección 4: Funciones Avanzadas (Manipulación de Datos) --

-- Ejercicio 21: Nombres Completos: Muestra una lista de los primeros 100 empleados con su nombre y apellido combinados en una sola columna llamada nombre_completo --
select emp_no,concat(first_name," ",last_name) as nombre_completo from employees where emp_no <= 10101;
-- Ejercicio 22: Antigüedad del Empleado: Calcula la antigüedad en años de cada empleado (desde hire_date hasta la fecha actual). Muestra el número de empleado y su antigüedad. --
select emp_no,first_name,hire_date,timestampdiff(year,hire_date,curdate()) as anios_en_la_empresa from employees;
-- Ejercicio 23 Categorización de Salarios con CASE: Clasifica los salarios actuales de los empleados en tres categorías: o 'Bajo': si es menor a 50,000. o 'Medio': si está entre 50,000 y 90,000. o Alto': si es mayor a 90,000.--
select employees.emp_no,salary, case when salary <= 50000 then "Bajo" when salary > 50000 and salary <= 90000 then "Medio" when salary > 90000 then "Alto" end as Tipo_salario from salaries inner join employees on employees.emp_no = salaries.emp_no;
-- Ejercicio 24: Mes de Contratación: Genera un reporte que cuente cuántos empleados fueron contratados en cada mes del año (independientemente del año). --
select month(hire_date) as mes,count(*) as contratados from employees group by mes;
-- Ejercicio 25: Iniciales de Empleados: Crea una columna que muestre las iniciales de cada empleado (por ejemplo, para 'Georgi Facello' sería 'G.F.'). --
select concat(substring(first_name,1,1),".",substring(last_name,1,1)) as Iniciales from employees; 

-- Sección 5: Desafío Final (Combinando Todo) --

-- Ejercicio 26: Departamento con el Mejor Salario Promedio: ¿Qué departamento tiene el salario promedio actual más alto? --
select dept_name,avg(salary) as promedio from departments inner join dept_emp on departments.dept_no = dept_emp.dept_no inner join salaries on dept_emp.emp_no = salaries.emp_no group by dept_name order by promedio desc limit 1;
-- Ejercicio 27: Gerente con Más Tiempo en el Cargo: Encuentra al gerente que ha estado en su puesto por más tiempo. Muestra su nombre y el número de días en el cargo --
select first_name,timestampdiff(day, from_date,curdate()) as dias_en_la_empresa from employees inner join dept_manager on employees.emp_no = dept_manager.emp_no order by dias_en_la_empresa desc,dept_manager.emp_no asc limit 1;
-- Ejercicio 28: Incremento Salarial por Empleado: Para el empleado 10001, calcula la diferencia entre su primer salario y su salario actual. --
select employees.emp_no,first_name,last_name,min(case when hire_date = from_date then salary end) as Primer_salario , max(case when to_date = '9999-01-01' then salary end) as Salario_actual , max(case when to_date = "9999-01-01" then salary end) - min(case when hire_date = from_date then salary end) as Diferencia from employees inner join salaries on employees.emp_no = salaries.emp_no where employees.emp_no = 10001 group by employees.emp_no;
-- Ejercicio 29: Empleados Contratados el Mismo Día: Encuentra todos los pares de empleados que fueron contratados en la misma fecha. --
select hire_date as Fecha_Contratacion, group_concat(concat(first_name," ",last_name," ")) as Empleados from employees group by hire_date having count(*) > 1 order by hire_date; 
-- Ejercicio 30: . El Ingeniero Mejor Pagado: ¿Quién es el 'Senior Engineer' con el salario actual más alto en toda la empresa? Muestra su nombre, apellido y salario. --
select first_name,last_name,salary,title as Empleado from employees inner join salaries on employees.emp_no = salaries.emp_no inner join titles on employees.emp_no = titles.emp_no where title = "Senior Engineer" and salaries.to_date = "9999-01-01" order by salary desc limit 1;
