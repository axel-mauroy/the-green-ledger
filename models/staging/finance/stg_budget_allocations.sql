SELECT
    CAST(department AS string) AS department,
    CAST(budget_amount AS numeric) AS budget_amount,
    CAST(fiscal_year AS int) AS fiscal_year
FROM (SELECT 'Logistics' as department, 50000 as budget_amount, 2026 as fiscal_year) -- Inline for example
