WITH capital_data AS (
    SELECT
        CASE
            WHEN authorizedcapital <= 100000 THEN '<= 1L'
            WHEN authorizedcapital <= 1000000 THEN '1L to 10L'
            WHEN authorizedcapital <= 10000000 THEN '10L to 1Cr'
            WHEN authorizedcapital <= 100000000 THEN '1Cr to 10Cr'
            ELSE '> 10Cr'
        END AS capital_range
    FROM
        company_maharashtra
)
SELECT
    capital_range,
    COUNT(*) AS company_count
FROM
    capital_data
GROUP BY
    capital_range
ORDER BY
    CASE
        capital_range
        WHEN '<= 1L' THEN 1
        WHEN '1L to 10L' THEN 2
        WHEN '10L to 1Cr' THEN 3
        WHEN '1Cr to 10Cr' THEN 4
        WHEN '> 10Cr' THEN 5
    END;