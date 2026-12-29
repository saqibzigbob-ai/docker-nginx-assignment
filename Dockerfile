
# Base image
FROM ubuntu:latest

# Install NGINX
RUN apt-get update && apt-get install -y nginx && rm -rf /var/lib/apt/lists/*

# Remove default NGINX site
RUN rm -f /etc/nginx/sites-enabled/default

# Copy website and configuration
RUN mkdir -p /var/www/mysite

COPY index.html /var/www/mysite/index.html
COPY mysite.conf /etc/nginx/conf.d/mysite.conf

# Expose port 80
EXPOSE 80

# Start NGINX
ENTRYPOINT ["nginx", "-g", "daemon off;"]
