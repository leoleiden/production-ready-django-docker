# ==========================================
# STAGE 1: Build (Dependency resolution and compilation)
# ==========================================
# Using ARG for flexible base image versioning
ARG PYTHON_VERSION=3.9-slim
FROM python:${PYTHON_VERSION} AS builder

# Set the working directory
WORKDIR /app

# Prevent Python from writing .pyc files to disk
ENV PYTHONDONTWRITEBYTECODE=1
# Optimize logs for Docker (unbuffered output)
ENV PYTHONUNBUFFERED=1

# Install system dependencies required for compiling packages
RUN apt-get update && apt-get install -y --no-install-recommends \
    gcc \
    && rm -rf /var/lib/apt/lists/*

# Copy only requirements to cache the Docker layer
COPY requirements.txt .

# Build wheels for all dependencies instead of installing them directly
RUN pip wheel --no-cache-dir --no-deps --wheel-dir /app/wheels -r requirements.txt

# ==========================================
# STAGE 2: Run (Final lightweight image)
# ==========================================
ARG PYTHON_VERSION=3.9-slim
FROM python:${PYTHON_VERSION} AS runner

WORKDIR /app

# Optimize logs for Docker in the final container
ENV PYTHONUNBUFFERED=1

# Copy compiled wheels from the builder stage
COPY --from=builder /app/wheels /wheels
COPY --from=builder /app/requirements.txt .

# Install packages from local wheels (fast and doesn't require gcc)
RUN pip install --no-cache /wheels/* \
    && rm -rf /wheels

# Copy the entire project code
COPY . .

# Execute database migrations during image build (as required by README)
RUN python manage.py migrate

# Expose the application port
EXPOSE 8080

# Start the Django server on the specified port
CMD ["python", "manage.py", "runserver", "0.0.0.0:8080"]