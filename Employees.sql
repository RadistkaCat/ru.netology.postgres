CREATE TABLE IF NOT EXISTS Employees (
	employee_id SERIAL PRIMARY KEY,
	manager_id INTEGER NULL REFERENCES Employees(employee_id),
	employee_name VARCHAR(60),
	department_name VARCHAR(60)
);
