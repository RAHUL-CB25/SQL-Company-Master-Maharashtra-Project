WITH top_5 AS (
    SELECT
        companyindustrialclassification,
        COUNT(*) AS total_count
    FROM
        company_maharashtra
    WHERE
        companyregistrationdate_date >= '2015-01-01'
        AND companyregistrationdate_date < '2025-01-01'
    GROUP BY
        companyindustrialclassification
    ORDER BY
        total_count DESC
    LIMIT
        5
)
SELECT
    EXTRACT(
        YEAR
        FROM
            c.companyregistrationdate_date
    ) :: INT AS year,
    c.companyindustrialclassification AS business_activity,
    COUNT(*) AS registration_count
FROM
    company_maharashtra c
    JOIN top_5 t ON c.companyindustrialclassification = t.companyindustrialclassification
WHERE
    c.companyregistrationdate_date >= '2015-01-01'
    AND c.companyregistrationdate_date < '2025-01-01'
GROUP BY
    EXTRACT(
        YEAR
        FROM
            c.companyregistrationdate_date
    ),
    c.companyindustrialclassification
ORDER BY
    year,
    registration_count DESC;