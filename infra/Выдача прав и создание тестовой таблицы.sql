-- Подключение к lab_db выполняется отдельно (см. ниже)
-- Этот скрипт выполняется в базе lab_db

-- Ключевой шаг для PostgreSQL 15+/16: явные права на схему public
GRANT USAGE ON SCHEMA public TO lab_user;
GRANT CREATE ON SCHEMA public TO lab_user;

-- Тестовая таблица и данные
CREATE TABLE students (id serial primary key, name text, group_id int);
INSERT INTO students (name, group_id) VALUES
  ('Иванов', 1), ('Петров', 1), ('Сидоров', 2);