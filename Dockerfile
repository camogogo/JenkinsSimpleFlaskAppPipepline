# Use Python 3 Alpine as the base image
FROM python:3-alpine

# Set the working directory in the container
WORKDIR /app

# Install dependencies
RUN pip install Flask

# Copy application code into the container
COPY flaskr/ flaskr/

# Expose port 8888 for the Flask application
EXPOSE 8888

# Set environment variables for Flask
ENV FLASK_APP=flaskr
ENV FLASK_RUN_HOST=0.0.0.0
ENV FLASK_RUN_PORT=8888

# Initialize the database (optional but can be included based on your setup)
RUN flask init-db

# Use ENTRYPOINT to define the command to run the Flask application
ENTRYPOINT ["flask", "run"]