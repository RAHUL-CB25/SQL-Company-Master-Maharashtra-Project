# Company Maharashtra SQL Project

A PostgreSQL-based SQL project for analyzing company registration data from Maharashtra using SQL queries.

## 1. Project Structure

```text
Company_Master_Maharashtra_sql/
├── data/
├── queries/
├── create_db.sql
├── create_company_table.sql
├── .gitignore
└── README.md
```

## 2. Requirements

* PostgreSQL
* `psql` command-line client
* Company Maharashtra database and required tables
* Git

Check PostgreSQL installation:

```bash
psql --version
```

Check Git installation:

```bash
git --version
```

## 3. Clone the Project

Clone the project repository:

```bash
git clone https://gitlab.com/mountblue/38_3/rahul/sql-company-master-maharashtra-project.git
```

Move into the project directory:

```bash
cd Company_Master_Maharashtra_sql
```

Check the project files:

```bash
ls
```

## 4. Database Creation

### Local PostgreSQL

This project was developed and tested with PostgreSQL running on the local computer, so `localhost` is used.

Create the database:

```bash
psql -U <POSTGRES_USER> -h localhost -f create_db.sql
```

Or create the database directly:

```bash
createdb -U <POSTGRES_USER> -h localhost company_maharashtra
```

## 5. Local `localhost` Setup

Connect to the local Company Maharashtra database:

```bash
psql -U <POSTGRES_USER> -d company_maharashtra -h localhost
```

Create the required company table:

```bash
psql -U <POSTGRES_USER> -d company_maharashtra -h localhost -f create_company_table.sql
```

Create the ZIP code table:

```bash
psql -U <POSTGRES_USER> -d company_maharashtra -h localhost -f create_zip_code_table.sql
```

## 6. Remote Server IP / Hostname Setup

For a PostgreSQL database hosted on another machine:

```bash
psql -U <POSTGRES_USER> -d company_maharashtra -h <SERVER_IP_OR_HOSTNAME>
```

Example:

```bash
psql -U <POSTGRES_USER> -d company_maharashtra -h db.example.com
```

For a remote PostgreSQL setup, replace `localhost` with the appropriate server IP address or hostname.

## 7. Connecting to the Database

Connect using:

```bash
psql -U <POSTGRES_USER> -d company_maharashtra -h localhost
```

Inside PostgreSQL, check the available tables:

```sql
\dt
```

Check the structure of the company table:

```sql
\d company_maharashtra
```

Check the structure of the ZIP code table:

```sql
\d zip_code
```

Exit PostgreSQL:

```sql
\q
```

## 8. Running SQL Query Files

From the project root:

```bash
psql -U <POSTGRES_USER> -d company_maharashtra -h localhost -f queries/<filename>.sql
```

Example:

```bash
psql -U <POSTGRES_USER> -d company_maharashtra -h localhost -f queries/authorized_capital.sql
```

Another example:

```bash
psql -U <POSTGRES_USER> -d company_maharashtra -h localhost -f queries/company_registration_by_year.sql
```

Another example:

```bash
psql -U <POSTGRES_USER> -d company_maharashtra -h localhost -f queries/company_registration_2015_by_district.sql
```

For the grouped registration analysis:

```bash
psql -U <POSTGRES_USER> -d company_maharashtra -h localhost -f queries/4_grouped_registration_by_activity.sql
```

If you are already inside the `queries` directory:

```bash
psql -U <POSTGRES_USER> -d company_maharashtra -h localhost -f <filename>.sql
```

## 9. Basic Password Troubleshooting

When PostgreSQL asks:

```text
Password for user <POSTGRES_USER>:
```

Enter your PostgreSQL user password.

If authentication fails, verify the username and password.

To reset the PostgreSQL user password:

```bash
sudo -u postgres psql
```

Then:

```sql
ALTER USER <POSTGRES_USER> WITH PASSWORD 'your_password';
```

## 10. Short Project Workflow

```bash
git clone <GITLAB_REPOSITORY_URL>

cd Company_Master_Maharashtra_sql

psql -U <POSTGRES_USER> -d company_maharashtra -h localhost

psql -U <POSTGRES_USER> -d company_maharashtra -h localhost -f queries/<filename>.sql
```

For a remote PostgreSQL server, replace `localhost` with `<SERVER_IP_OR_HOSTNAME>`.
