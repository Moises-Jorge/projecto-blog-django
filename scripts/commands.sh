#!/bin/sh
set -e # Encerra a execucao do script quando um comando falhar

while ! nc -z $POSTGRES_HOST $POSTGRES_PORT; do
	echo "🟡 Waiting for Postgres Database Startup ($POSTGRES_HOST $POSTGRES_PORT) ..."
	sleep 0.1
done

echo "✅ Postgres Database Started Successfully ($POSTGRES_HOST $POSTGRES_PORT)!"

python manage.py collectstatic
python manage.py migrate
python manage.py runserver
