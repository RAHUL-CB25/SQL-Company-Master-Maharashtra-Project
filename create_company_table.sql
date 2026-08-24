
DROP TABLE IF EXISTS company_maharashtra;

CREATE TABLE company_maharashtra (
    CIN VARCHAR(50),
    CompanyName VARCHAR(300),
    CompanyROCcode VARCHAR(50),
    CompanyCategory VARCHAR(100),
    CompanySubCategory VARCHAR(100),
    CompanyClass VARCHAR(100),
    AuthorizedCapital NUMERIC,
    PaidupCapital NUMERIC,
    CompanyRegistrationdate_date DATE,
    Registered_Office_Address VARCHAR(400),
    Listingstatus VARCHAR(50),
    CompanyStatus VARCHAR(100),
    CompanyStateCode VARCHAR(50),
    CompanyIndian_Foreign_Company VARCHAR(50),
    nic_code VARCHAR(50),
    CompanyIndustrialClassification VARCHAR(300)
);

\copy company_maharashtra  FROM 'data/Maharastra_data.csv' DELIMITER ',' CSV HEADER;

SELECT *
FROM company_maharashtra ;