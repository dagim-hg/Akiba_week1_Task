\# Knowledge Base / Support Docs API



\## Project Overview



This project is a Knowledge Base / Support Docs API database built using PostgreSQL and raw SQL.



It is part of the Phase 2 Week 1 capstone project.



\## Technologies



\- Python 3.14

\- PostgreSQL 18

\- pgAdmin 4

\- psycopg2-binary

\- python-dotenv

\- Git and GitHub



\## Project Structure



```text

Akiba\_week1/

├── database/

├── scripts/

├── docs/

├── .env.example

├── .gitignore

├── requirements.txt

└── README.md

```



\## Database Configuration



Database name: `knowledge\_base`



Database system: PostgreSQL



\## Python Environment Setup



Create a virtual environment:



```bash

python -m venv venv

```



Activate it on Windows:



```bash

venv\\Scripts\\activate

```



Install dependencies:



```bash

pip install -r requirements.txt

```



\## Environment Variables



Create a `.env` file using `.env.example` as a template.



Update the values with your PostgreSQL credentials.



Never upload `.env` or database passwords to GitHub.



\## Project Progress



\- \[x] Python environment setup

\- \[x] PostgreSQL database creation

\- \[ ] Database schema design

\- \[ ] Sample data insertion

\- \[ ] Analytical SQL queries

\- \[ ] Index analysis

\- \[ ] Python database connection

