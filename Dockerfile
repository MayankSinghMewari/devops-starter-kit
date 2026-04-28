# ── Stage 1: Base image ──────────────────────────────────────────
FROM python:3.12-slim

# Set working directory inside container
WORKDIR /app

# Copy dependency file first (layer caching optimization)
COPY app/requirements.txt .

# Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy application source
COPY app/ .

# Expose the port Flask runs on
EXPOSE 5000

# Run app with gunicorn (production-grade server)
CMD ["gunicorn", "--bind", "0.0.0.0:5000", "app:app"]
