#!/usr/bin/env bash
set -e

# -----------------------------
# Usage: ./deploy.sh <EC2_IP>
# Example: ./deploy.sh 3.92.100.15
# -----------------------------

EC2_IP=$1
IMAGE_NAME="nest-grow:latest"
TAR_FILE="nest-grow.tar"

if [ -z "$EC2_IP" ]; then
  echo "❌ Usage: $0 <EC2_IP>"
  exit 1
fi

echo "🚀 Building Docker image..."
docker buildx build --platform linux/amd64 -t $IMAGE_NAME .

echo "📦 Saving image to $TAR_FILE..."
docker save $IMAGE_NAME -o $TAR_FILE

echo "📤 Copying tarball to EC2..."
scp $TAR_FILE ubuntu@"$EC2_IP":~/

echo "🔧 Deploying on EC2..."
ssh ubuntu@"$EC2_IP" <<'EOF'
set -e
APP_NAME="nestjs"
IMAGE_NAME="nest-grow:latest"
TAR_FILE="nest-grow.tar"

echo "🗑️ Removing old container (if any)..."
sudo docker rm -f $APP_NAME || true

echo "📥 Loading new image..."
sudo docker load -i ~/$TAR_FILE

echo "🚀 Starting new container..."
sudo docker run -d --name $APP_NAME \
  -p 80:3000 \
  --restart unless-stopped \
  -e NODE_ENV=production \
  $IMAGE_NAME

echo "✅ Deployment finished!"
sudo docker ps --filter "name=$APP_NAME"
EOF

echo "🌍 App should be available at: http://$EC2_IP"
