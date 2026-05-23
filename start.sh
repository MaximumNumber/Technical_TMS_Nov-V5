#!/bin/bash
set -e

echo "=== TMS Django Server Starting ==="

# Activate Python environment
export PATH="/home/runner/.local/bin:/home/runner/workspace/.pythonlibs/bin:$PATH"
export PYTHONPATH="/home/runner/workspace"

cd /home/runner/workspace

echo "Running migrations..."
python manage.py migrate --noinput 2>&1

echo "Collecting static files..."
python manage.py collectstatic --noinput 2>&1

echo "Seeding system admin (if needed)..."
python manage.py seed_admin --username admin --password admin123 2>&1 || true

echo "=== Starting Django on port 5000 ==="
exec python manage.py runserver 0.0.0.0:5000
