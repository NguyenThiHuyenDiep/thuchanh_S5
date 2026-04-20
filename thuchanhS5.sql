create database sp_cntt3;
USE sp_cntt3;
-- Tạo bang category 
CREATE TABLE categories (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);
CREATE TABLE products (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    salary DECIMAL(10, 2),
    status VARCHAR(20) DEFAULT 'active',
    department_id INT,
    CONSTRAINT fk_dept FOREIGN KEY (department_id) REFERENCES departments(department_id)
    );

INSERT INTO departments (department_id, department_name, location) VALUES
(15, 'IT Development', 'Hanoi'),
(25, 'Human Resources', 'Da Nang'),
(35, 'Sales & Marketing', 'HCM City'),
(45, 'R&D', 'Hanoi');

-- Thêm dữ liệu vào bảng employees
INSERT INTO employees (full_name, salary, status, department_id) VALUES
('iphone 5', 900000, 'active', 10),
('ihone 6', 1500000, 'active', 10),
('iphone 7', 2000000, 'inactive', 10),
('iphone 8', 3000000, 'active', 20),
('iphone 14', 3500000, 'active', 30),
('iphone 11', 4500000, 'active', 10),
('iphone 12', 5000000, 'active', 30),
('iphone 13', 6000000, 'inactive', 20);
select department_id, sum(salary) as totol_salary
from employees
where status = 'active'
group by department_id
having sum(salary) > 1000000
order by sum(salary) DESC
limit 2
offset 1;

