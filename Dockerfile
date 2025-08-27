# Use Ubuntu as the base image
FROM ubuntu:20.04

# Prevent interactive prompts during package installation
ENV DEBIAN_FRONTEND=noninteractive

# Update, install curl, Node.js, and npm in one layer
RUN apt-get update && \
    apt-get install -y curl && \
    curl -sL https://deb.nodesource.com/setup_16.x | bash - && \
    apt-get install -y nodejs && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Set working directory inside container
WORKDIR /app

# Copy package files first (better cache usage)
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy application files
COPY . .

# Expose app port
EXPOSE 3000

# Run the server
CMD ["node", "server.js"]
