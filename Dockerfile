# Use the official Python image from the Docker Hub
FROM python:3.9

# Create a non-root user with the same UID and GID as the host user
ARG USER_ID=1000
ARG GROUP_ID=1000
RUN groupadd -g ${GROUP_ID} myuser && \
    useradd -m -u ${USER_ID} -g ${GROUP_ID} myuser

# Set the working directory
WORKDIR /code

# Copy the requirements file
COPY requirements.txt /code/

# Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy the project files
COPY . /code/

# Change ownership of the code directory
RUN chown -R myuser:myuser /code

# Switch to the non-root user
USER myuser
