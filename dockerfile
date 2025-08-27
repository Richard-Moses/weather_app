<<<<<<< HEAD
# Base image
FROM python:3.11-slim

# Set working directory
WORKDIR /app

# Copy files
COPY requirements.txt .
COPY app.py .

# Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Set entrypoint
ENTRYPOINT ["python", "app.py"]
=======
# Use a lightweight Nginx image as the base
FROM nginx:alpine

# Copy the static HTML content into the Nginx default web directory
# The website content is in the parent directory relative to the Dockerfile
COPY . /Users/vanmo/OneDrive/Desktop/qtech123/usr/share/nginx/html/nginx/html



# Expose port 80, the default HTTP port Nginx listens on
EXPOSE 80
# The default command of the Nginx image starts the web server
# No need to specify CMD here unless you want to override it
>>>>>>> 0278a85d788beb805b27aa5aa0543f67e491810f
