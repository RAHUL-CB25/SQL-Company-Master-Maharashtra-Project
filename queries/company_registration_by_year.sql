SELECT
    EXTRACT(
        YEAR
        FROM
            CompanyRegistrationdate_date
    ) AS registration_year,
    COUNT(*) AS company_count
FROM
    company_maharashtra
WHERE
    CompanyRegistrationdate_date IS NOT NULL
GROUP BY
    registration_year
ORDER BY
    registration_year;