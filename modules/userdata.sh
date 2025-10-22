#!/bin/bash
yum update -y
yum install -y docker amazon-cloudwatch-agent
systemctl start docker
systemctl enable docker

# Install docker-compose
curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" \
  -o /usr/local/bin/docker-compose
chmod +x /usr/local/bin/docker-compose

# Create app folder
mkdir -p /opt/hashicups
cd /opt/hashicups

cat <<'EOF' > conf.json
{
    "db_connection": "host=product-db port=5432 user=postgres password=password dbname=products sslmode=disable",
    "bind_address": ":9090",
    "metrics_address": ":9103"
}

EOF

cat <<'EOF' > nginx.conf
proxy_cache_path /var/cache/nginx levels=1:2 keys_zone=STATIC:10m inactive=7d use_temp_path=off;

upstream frontend_upstream {
  server frontend:3000;
}

server {
  listen 80;
  server_name  localhost;

  server_tokens off;

  gzip on;
  gzip_proxied any;
  gzip_comp_level 4;
  gzip_types text/css application/javascript image/svg+xml;

  proxy_http_version 1.1;
  proxy_set_header Upgrade $http_upgrade;
  proxy_set_header Connection 'upgrade';
  proxy_set_header Host $host;
  proxy_cache_bypass $http_upgrade;

  location /_next/static {
    proxy_cache STATIC;
    proxy_pass http://frontend_upstream;

    # For testing cache - remove before deploying to production
    add_header X-Cache-Status $upstream_cache_status;
  }

  location /static {
    proxy_cache STATIC;
    proxy_ignore_headers Cache-Control;
    proxy_cache_valid 60m;
    proxy_pass http://frontend_upstream;

    # For testing cache - remove before deploying to production
    add_header X-Cache-Status $upstream_cache_status;
  }

  location / {
    proxy_pass http://frontend_upstream;
  }

  location /api {
    proxy_pass http://public-api:8080;
  }
}


EOF

# Docker Compose file
cat <<'EOF' > docker-compose.yml
version: '3.8'
services:
  frontend:
    image: 'hashicorpdemoapp/frontend:v1.0.4'
    environment:
      - NEXT_PUBLIC_PUBLIC_API_URL=http://localhost
      - NEXT_PUBLIC_FOOTER_FLAG=This is the next level.
    logging:
      driver: awslogs
      options:
        awslogs-region: us-west-1
        awslogs-group: /ec2/sana-demo
        awslogs-stream: frontend
  nginx:
    image: nginx:alpine
    links:
      - 'public-api:public-api'
    volumes:
      - type: bind
        source: ./nginx.conf
        target: /etc/nginx/conf.d/default.conf
    ports:
      - 80:80
  public-api:
    image: 'hashicorpdemoapp/public-api:v0.0.6'
    environment:
      - PRODUCT_API_URI=http://product-api:9090
      - PAYMENT_API_URI=http://payments:8080
    logging:
      driver: awslogs
      options:
        awslogs-region: us-west-1
        awslogs-group: /ec2/sana-demo
        awslogs-stream: public-api
    links:
      - 'product-api:product-api'
      - 'payments:payments'
    ports:
      - '8080:8080'
  product-api:
    image: 'hashicorpdemoapp/product-api:v0.0.20'
    volumes:
      - type: bind
        source: ./conf.json
        target: /conf.json
    links:
      - 'product-db:product-db'
    ports:
      - '9090:9090'
  product-db:
    image: 'hashicorpdemoapp/product-api-db:v0.0.20'
    ports:
      - '5432:5432'
    environment:
      - POSTGRES_DB=products
      - POSTGRES_PASSWORD=password
      - POSTGRES_USER=postgres
  payments:
    image: 'hashicorpdemoapp/payments:latest'

EOF

cat <<'EOF' > /opt/aws/amazon-cloudwatch-agent/bin/config.json
{
  "logs": {
    "logs_collected": {
      "files": {
        "collect_list": [
          { 
            "file_path": "/var/log/messages", 
            "log_group_name": "/ec2/sana-demo", 
            "log_stream_name": "{instance_id}-sys" 
          }
        ]
      }
    }
  }
}
EOF

/opt/aws/amazon-cloudwatch-agent/bin/amazon-cloudwatch-agent-ctl \
  -a fetch-config -m ec2 -c file:/opt/aws/amazon-cloudwatch-agent/bin/config.json -s

sleep 10

/usr/local/bin/docker-compose up -d


