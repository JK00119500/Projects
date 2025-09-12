#!/bin/bash
set -e

# Variables
APP_NAME="flask-app"
EC2_USER="ec2-user"
EC2_HOST="your-ec2-public-ip"
PEM_PATH="~/.ssh/your-key.pem"

echo "[INFO] Deploying $APP_NAME to $EC2_HOST"

# Copy project files to EC2
scp -i $PEM_PATH -r . $EC2_USER@$EC2_HOST:/home/$EC2_USER/$APP_NAME

# SSH into EC2 and run Flask app
ssh -i $PEM_PATH $EC2_USER@$EC2_HOST << EOF
    cd $APP_NAME
    nohup python3 app.py > app.log 2>&1 &
EOF

echo "[SUCCESS] Application deployed at http://$EC2_HOST:5000"
