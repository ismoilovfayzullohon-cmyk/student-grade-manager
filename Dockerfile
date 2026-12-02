# Use python:3.12-slim as the base image
FROM python:3.12-slim

# Set the working directory in the container
WORKDIR /app

# Copy the requirements.txt file into the container
COPY requirements.txt .

# Install dependencies
RUN pip install --no-cache-dir .

# Copy the app.py file into the container
COPY app.py .

# Expose TCP port 5000
EXPOSE 5000

# Start the application using python app.py
CMD ["python", "app.py"]
