##!/bin/bash
#set -Eeuo pipefail
#
#AWS_REGION="ap-south-1"
#AWS_ACCOUNT_ID="575421623777"
#ECR_REPOSITORY="github-actions-demo"
#IMAGE_TAG_FILE="/opt/github-actions-demo/image_tag"
#CONTAINER_NAME="github-actions-demo"
#
#
#IMAGE_TAG=$(cat "$IMAGE_TAG_FILE")
#ECR_REGISTRY="${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com"
#IMAGE_URI="${ECR_REGISTRY}/${ECR_REPOSITORY}:${IMAGE_TAG}"
#
#aws ecr get-login-password --region "$AWS_REGION" \
#  | docker login --username AWS --password-stdin "$ECR_REGISTRY"
#
#docker pull "$IMAGE_URI"
#
#docker run -d --name "$CONTAINER_NAME" --restart unless-stopped -p 8080:9090 "$IMAGE_URI"
#
#echo "Application started with image: $IMAGE_URI"


#!/bin/bash
set -Eeuo pipefail

AWS_REGION="ap-south-1"
AWS_ACCOUNT_ID="575421623777"
ECR_REPOSITORY="github-actions-demo"
IMAGE_TAG_FILE="/opt/github-actions-demo/image_tag"
CONTAINER_NAME="github-actions-demo"

IMAGE_TAG=$(cat "$IMAGE_TAG_FILE")

ECR_REGISTRY="${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com"
IMAGE_URI="${ECR_REGISTRY}/${ECR_REPOSITORY}:${IMAGE_TAG}"

echo "Removing existing application container, if present..."

docker rm -f "$CONTAINER_NAME" 2>/dev/null || true

echo "Logging into Amazon ECR..."

aws ecr get-login-password --region "$AWS_REGION" \
  | docker login --username AWS --password-stdin "$ECR_REGISTRY"

echo "Pulling application image..."

docker pull "$IMAGE_URI"

echo "Starting application container..."

docker run -d \
  --name "$CONTAINER_NAME" \
  --restart unless-stopped \
  -p 8080:9090 \
  "$IMAGE_URI"

echo "Application started with image: $IMAGE_URI"
