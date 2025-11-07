# ======================================
# Containerfile for Django Diabetes Prediction App
# ======================================

# Base Python image
FROM python:3.10-slim

# Prevent Python from writing pyc files and buffer output
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Set working directory
WORKDIR /app

# Copy dependency file first and install
COPY requirements.txt /app/
RUN pip install --no-cache-dir -r requirements.txt

# Copy the whole project into the container
COPY . /app/

# Make entrypoint executable
RUN chmod +x /app/entrypoint.sh

# Expose Django port
EXPOSE 8000

# Run the entrypoint script (handles migrations & static files)
ENTRYPOINT ["/app/entrypoint.sh"]

# Start Gunicorn server for Django
CMD ["gunicorn", "diabetes_project.wsgi:application", "--bind", "0.0.0.0:8000", "--workers", "3"]

