DROP TABLE IF EXISTS zip_code;

CREATE TABLE zip_code (
   City_Town VARCHAR(100),
   Pin_Code NUMERIC,
   District VARCHAR(100),
   State VARCHAR(100),
   Country VARCHAR(100)
);

\copy zip_code FROM 'data/zip.csv' DELIMITER ',' CSV HEADER;

SELECT *
FROM zip_code;