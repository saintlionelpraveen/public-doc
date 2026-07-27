# Whatomate: Installation & Setup Guide

This document outlines the official installation process to set up the Whatomate system from scratch in a production environment.

## Prerequisites
Before you begin, ensure your server or local environment has the following installed:
- **Node.js** (v18+ recommended)
- **Go** (v1.20+ recommended)
- **Docker & Docker Compose** (for PostgreSQL database)
- **PM2** (Process Manager for Node.js - `npm install -g pm2`)
- **Nginx** (for reverse proxy and SSL)

## Step 1: Clone the Repository
Clone the Whatomate source code to your target machine:
```bash
git clone https://github.com/PrasanaKumarA/WhatoMate.git
cd WhatoMate
```

## Step 2: Database Setup
Whatomate relies on a Dockerized PostgreSQL instance for the primary backend CRM, and a local SQLite database for the Node.js middleware.

1. Start the backend PostgreSQL database using Docker:
```bash
docker-compose up -d
```
2. Verify that the container is running and healthy.
3. For the Node.js middleware, ensure the directory has read/write permissions for the local SQLite database (`crm.db`):
```bash
chmod 775 .
touch crm.db
chmod 664 crm.db
```

## Step 3: Install Middleware Dependencies
Navigate to the Node.js middleware directory and install dependencies:
```bash
npm install --production
```

## Step 4: Environment Variables
Create a `.env` file in the root directory. Please refer to the [Configuration Guide](./03_configuration.md) for the exact variable mappings required.

## Step 5: Start the Services
### 1. Start the Go Backend
Ensure your Go backend service is compiled and running (typically on port `8080`).
```bash
go build -o whatomate-backend ./cmd/server
./whatomate-backend
```
*(Consider wrapping the Go binary in a systemd service for production).*

### 2. Start the Node.js Middleware with PM2
Launch the middleware application using PM2 to ensure it stays alive continuously:
```bash
pm2 start src/server.js --name "whatomate-bot"
pm2 startup
pm2 save
```
The middleware will typically run on port `3000`.

## Step 6: Reverse Proxy (Nginx) and SSL
Meta Webhooks require secure HTTPS connections. You must configure Nginx to proxy traffic to the middleware.

1. Create an Nginx configuration file (`/etc/nginx/sites-available/whatomate`):
```nginx
server {
    listen 80;
    server_name yourdomain.com;

    location / {
        proxy_pass http://localhost:3000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_cache_bypass $http_upgrade;
    }
}
```
2. Enable the site and generate an SSL certificate:
```bash
sudo ln -s /etc/nginx/sites-available/whatomate /etc/nginx/sites-enabled/
sudo nginx -t
sudo systemctl reload nginx
sudo apt install certbot python3-certbot-nginx
sudo certbot --nginx -d yourdomain.com
```

Your Whatomate instance is now installed and securely exposed! Proceed to the [Configuration Guide](./03_configuration.md) to link it with Meta and set up your dashboard.

