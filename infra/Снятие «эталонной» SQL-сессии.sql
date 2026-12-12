CREATE ROLE readonly_role;
GRANT CONNECT ON DATABASE lab_db TO readonly_role;
GRANT USAGE ON SCHEMA public TO readonly_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO readonly_role;

SET ROLE readonly_role;
SELECT * FROM students LIMIT 3;
CREATE TABLE test_access (id int);
RESET ROLE;