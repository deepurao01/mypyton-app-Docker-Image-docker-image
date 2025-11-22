# Use a small official python base
FROM python:3.11-slim

# Set working directory
WORKDIR /app

# Copy requirements first (cache benefit)
COPY requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt

# Copy app code
COPY app.py ./

# Expose port and run
EXPOSE 5000
CMD ["python", "app.py"]