Initial Setup Guide:
  1. Install dependencies, pip install django and pip install psycopg[binary].
  2. Create a local PostgreSQL database named sampledb.
  3. Update the PASSWORD (and USER/PORT if needed) inside settings.py to match their local PostgreSQL setup.
  4. Populate the database using create_tables.sql and then sample_data.sql.
  5. Run python manage.py migrate.
  6. Run python manage.py runserver and open the link generated
