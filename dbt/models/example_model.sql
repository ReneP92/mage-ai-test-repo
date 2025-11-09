-- Example dbt model
-- This is a simple example model to get started

SELECT 
    1 as id,
    'Hello' as greeting,
    'World' as subject
UNION ALL
SELECT 
    2 as id,
    'Welcome' as greeting,
    'to dbt' as subject

