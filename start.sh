#!/bin/sh
set -e

alembic upgrade head
celery -A app.celery.tasks worker --loglevel=info --concurrency=2 &
celery -A app.celery.tasks beat --loglevel=info &
exec gunicorn --workers 2 --bind 0.0.0.0:${PORT:-5000} app.web_app.main:app
