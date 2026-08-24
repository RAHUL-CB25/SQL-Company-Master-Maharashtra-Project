SELECT
    z.district,
    COUNT(*) AS company_count
FROM
    company_maharashtra c
    JOIN zip_code z ON RIGHT(c.registered_office_address, 6) = z.pin_code :: TEXT
WHERE
    EXTRACT(
        YEAR
        FROM
            c.companyregistrationdate_date
    ) = 2015
GROUP BY
    z.district
ORDER BY
    company_count DESC;