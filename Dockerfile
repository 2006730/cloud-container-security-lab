# Pin base image to a lightweight slim version
FROM python:3.11-slim

# Create a non-root user for least privilege
RUN useradd -m appuser

WORKDIR /app
COPY app/app.py .

# Switch to non-root user before running the app
USER appuser

EXPOSE 8080
CMD ["python", "app.py"]
